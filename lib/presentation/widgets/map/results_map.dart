import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:maplibre_gl/maplibre_gl.dart';

import '../../../core/constants/constant_colors.dart';
import '../../../core/constants/constant_motion.dart';
import '../../../core/extensions/context_ex.dart';
import '../../../core/extensions/theme_ex.dart';
import '../../../core/network/api_client.dart';
import '../../../core/providers/highlight_provider.dart';
import '../../../core/providers/place_providers.dart';
import '../../../core/utils/money.dart';
import '../../../domain/models/building.dart';
import '../../../domain/models/city.dart';
import '../../../domain/models/place.dart';
import '../common/pressable.dart';
import 'map_camera.dart';
import 'price_pin.dart';
import 'street_style.dart';

typedef _Pin = ({Building building, int homes, String price});

/// Street map with the lowest matching price per building.
class ResultsMap extends ConsumerWidget {
  const ResultsMap({
    super.key,
    required this.map,
    required this.city,
    required this.matches,
    required this.placeId,
    required this.onChoose,
  });

  final CityMap map;
  final City city;
  final Map<String, BuildingMatch> matches;

  /// Place being searched. Used to position the map when there are no matches.
  final String? placeId;

  /// Called with a building ID.
  final ValueChanged<String> onChoose;

  MapCamera _cameraFor(Size size, List<_Pin> pins) {
    if (pins.isNotEmpty) return cameraFor(pins.map((pin) => pin.building.position), size);
    final place = map.positionOf(placeId);
    return place == null
        ? (centre: (lat: city.lat, lon: city.lon), zoom: kCityZoom)
        : (centre: place, zoom: kPlaceZoom);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final streets = ref.watch(streetsProvider);
    final pins = [
      for (final match in matches.values)
        if (map.buildingsById[match.buildingId] case final building?)
          (
            building: building,
            homes: match.homes,
            price: formatShortMoney(match.lowestPrice, city.currency),
          ),
    ];
    final style = streets.hasValue ? jsonEncode(streetStyle(streets.value, map.tracks)) : null;
    return Semantics(
      label: context.localization.map_label,
      container: true,
      explicitChildNodes: true,
      child: Stack(
        fit: StackFit.expand,
        children: [
          _PinButtons(pins: pins, onChoose: onChoose),
          const ColoredBox(color: kMapLand),
          if (style != null)
            LayoutBuilder(
              builder: (context, constraints) => _StreetMap(
                // Train lines are part of the style, so a different city needs a new map.
                key: ValueKey(city.id),
                style: style,
                pins: pins,
                camera: _cameraFor(constraints.biggest, pins),
                onChoose: onChoose,
              ),
            ),
        ],
      ),
    );
  }
}

/// Invisible buttons behind the map, one per pin. They make the pins reachable by keyboard and
/// screen reader.
///
/// Focusing one highlights its pin on the map.
class _PinButtons extends ConsumerWidget {
  const _PinButtons({required this.pins, required this.onChoose});

  final List<_Pin> pins;
  final ValueChanged<String> onChoose;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final highlight = ref.read(highlightedBuildingProvider.notifier);
    return ClipRect(
      child: Wrap(
        children: [
          for (final (:building, :homes, :price) in pins)
            Focus(
              canRequestFocus: false,
              skipTraversal: true,
              onFocusChange: (hasFocus) =>
                  hasFocus ? highlight.show(building.id) : highlight.hide(building.id),
              child: Pressable(
                label: '$price, ${context.localization.pin_label(context.nameOf(building), homes)}',
                onTap: () => onChoose(building.id),
                builder: (_, _) => const SizedBox.square(dimension: 1),
              ),
            ),
        ],
      ),
    );
  }
}

class _StreetMap extends ConsumerStatefulWidget {
  const _StreetMap({
    super.key,
    required this.style,
    required this.pins,
    required this.camera,
    required this.onChoose,
  });

  final String style;
  final List<_Pin> pins;
  final MapCamera camera;
  final ValueChanged<String> onChoose;

  @override
  ConsumerState<_StreetMap> createState() => _StreetMapState();
}

class _StreetMapState extends ConsumerState<_StreetMap> {
  static const String _sourceId = 'prices';
  static const String _highlightLayerId = 'price-lit';

  static final Set<Factory<OneSequenceGestureRecognizer>> _gestureRecognizers = {
    const Factory<OneSequenceGestureRecognizer>(EagerGestureRecognizer.new),
  };

  MapLibreMapController? _controller;

  bool _hasRequestedLayers = false;

  /// True once the price layers are on the map.
  bool _isReady = false;

  /// Pin images already uploaded to the map.
  final Set<String> _addedImages = {};

  double get _pixelRatio => MediaQuery.devicePixelRatioOf(context).clamp(1, 3);

  @override
  void didUpdateWidget(_StreetMap oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!listEquals(oldWidget.pins, widget.pins)) unawaited(_updatePins());
    if (oldWidget.camera != widget.camera) unawaited(_moveCamera());
  }

  void _onMapCreated(MapLibreMapController controller) {
    _controller = controller;
    controller.onFeatureTapped.add((_, _, id, _, _) => widget.onChoose(id));
    controller.onFeatureHover.add((_, _, id, _, event) {
      if (!mounted) return;
      final highlight = ref.read(highlightedBuildingProvider.notifier);
      event == HoverEventType.leave ? highlight.hide(id) : highlight.show(id);
    });
    if (kIsWeb) unawaited(_addLayersWhenReady());
  }

  /// On the web, the style-loaded callback only fires after all tiles have loaded. The pins don't
  /// need to wait for that, so poll until the style itself is there.
  Future<void> _addLayersWhenReady() async {
    while (mounted && !_hasRequestedLayers) {
      if (await _isStyleLoaded()) return _addLayers();
      await Future<void>.delayed(const Duration(milliseconds: 50));
    }
  }

  Future<bool> _isStyleLoaded() async {
    try {
      return (await _controller!.getLayerIds()).contains(kTopLayer);
    } on Object {
      // MapLibre throws a JS error if the style isn't ready.
      return false;
    }
  }

  Future<void> _addLayers() async {
    if (_hasRequestedLayers) return;
    _hasRequestedLayers = true;
    final controller = _controller!;
    final size = 1 / _pixelRatio;
    await controller.addGeoJsonSource(_sourceId, _toGeoJson(const []), promoteId: 'id');
    // Where pins would overlap, the building with fewer homes collapses to a dot.
    await controller.addCircleLayer(
      _sourceId,
      'price-dots',
      CircleLayerProperties(
        circleRadius: 6,
        circleColor: hexOf(kNavy),
        circleStrokeColor: hexOf(kPaper),
        circleStrokeWidth: 2,
      ),
    );
    await controller.addSymbolLayer(
      _sourceId,
      'price-pins',
      SymbolLayerProperties(
        iconImage: _imageExpression(isLit: false),
        iconSize: size,
        symbolSortKey: ['get', 'order'],
      ),
    );
    await controller.addSymbolLayer(
      _sourceId,
      _highlightLayerId,
      SymbolLayerProperties(
        iconImage: _imageExpression(isLit: true),
        iconSize: size,
        iconAllowOverlap: true,
        iconIgnorePlacement: true,
      ),
      filter: _matchesBuilding(ref.read(highlightedBuildingProvider)),
      enableInteraction: false,
    );
    if (!mounted) return;
    _isReady = true;
    await _updatePins();
  }

  static String _imageName(String price, {required bool isLit}) =>
      '${isLit ? 'lit' : 'price'} $price';

  /// MapLibre expression that resolves to the image name of a pin. Has to match [_imageName].
  static List<Object> _imageExpression({required bool isLit}) => [
    'concat',
    _imageName('', isLit: isLit),
    ['get', 'price'],
  ];

  static List<Object> _matchesBuilding(String? buildingId) => [
    '==',
    ['get', 'id'],
    buildingId ?? '',
  ];

  Future<void> _updatePins() async {
    final controller = _controller;
    if (controller == null || !_isReady) return;
    final pins = widget.pins;
    final (style, pixelRatio) = (context.smallStrongText.tabular, _pixelRatio);
    await Future.wait([
      for (final price in {for (final pin in pins) pin.price})
        for (final isLit in [false, true])
          if (_addedImages.add(_imageName(price, isLit: isLit)))
            drawPricePin(price, style: style, pixelRatio: pixelRatio, isLit: isLit).then(
              (picture) => controller.isDisposed
                  ? null
                  : controller.addImage(_imageName(price, isLit: isLit), picture),
            ),
    ]);
    // The search may have changed while the images were rendering.
    if (!mounted || !listEquals(pins, widget.pins)) return;
    await controller.setGeoJsonSource(_sourceId, _toGeoJson(pins));
  }

  static Json _toGeoJson(List<_Pin> pins) => {
    'type': 'FeatureCollection',
    'features': [
      for (final (:building, :homes, :price) in pins)
        {
          'type': 'Feature',
          'properties': {'id': building.id, 'price': price, 'order': -homes},
          'geometry': {
            'type': 'Point',
            'coordinates': [building.lon, building.lat],
          },
        },
    ],
  };

  Future<void> _moveCamera() async {
    final controller = _controller;
    if (controller == null) return;
    final update = CameraUpdate.newCameraPosition(_toCameraPosition(widget.camera));
    await (context.prefersReducedMotion
        ? controller.moveCamera(update)
        : controller.animateCamera(update, duration: kMotionTravel));
  }

  static CameraPosition _toCameraPosition(MapCamera camera) =>
      CameraPosition(target: LatLng(camera.centre.lat, camera.centre.lon), zoom: camera.zoom);

  @override
  Widget build(BuildContext context) {
    ref.listen(highlightedBuildingProvider, (_, buildingId) {
      if (_isReady) {
        unawaited(_controller!.setFilter(_highlightLayerId, _matchesBuilding(buildingId)));
      }
    });
    return Listener(
      // Claim wheel events so the page doesn't scroll while the map zooms.
      onPointerSignal: (event) =>
          GestureBinding.instance.pointerSignalResolver.register(event, (_) {}),
      child: RawGestureDetector(
        gestures: {
          EagerGestureRecognizer: GestureRecognizerFactoryWithHandlers<EagerGestureRecognizer>(
            EagerGestureRecognizer.new,
            (_) {},
          ),
        },
        child: ExcludeFocus(
          child: MapLibreMap(
            styleString: widget.style,
            initialCameraPosition: _toCameraPosition(widget.camera),
            gestureRecognizers: _gestureRecognizers,
            compassEnabled: false,
            dragEnabled: false,
            onMapCreated: _onMapCreated,
            onStyleLoadedCallback: () => unawaited(_addLayers()),
          ),
        ),
      ),
    );
  }
}
