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

/// The lowest price in each building that matches, on the streets of the city.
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

  /// What the search is around. The map goes there when nothing matches.
  final String? placeId;

  /// Gets the id of a building.
  final ValueChanged<String> onChoose;

  MapCamera _cameraIn(Size size, List<_Pin> pins) {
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
              builder: (context, constraints) => _Streets(
                // Another city has other trains, and they are part of the drawing.
                key: ValueKey(city.id),
                style: style,
                pins: pins,
                camera: _cameraIn(constraints.biggest, pins),
                onChoose: onChoose,
              ),
            ),
        ],
      ),
    );
  }
}

/// The prices for a keyboard and a screen reader, which cannot reach into the drawing.
///
/// They lie unseen under the map. The one with the focus lights up on it.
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

class _Streets extends ConsumerStatefulWidget {
  const _Streets({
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
  ConsumerState<_Streets> createState() => _StreetsState();
}

class _StreetsState extends ConsumerState<_Streets> {
  static const String _source = 'prices';
  static const String _lit = 'price-lit';

  static final Set<Factory<OneSequenceGestureRecognizer>> _everyGesture = {
    const Factory<OneSequenceGestureRecognizer>(EagerGestureRecognizer.new),
  };

  MapLibreMapController? _map;

  bool _hasAskedForLayers = false;

  /// Whether the layers for the prices are on the map.
  bool _isReady = false;

  /// The pictures that the map already has.
  final Set<String> _drawn = {};

  double get _pixelRatio => MediaQuery.devicePixelRatioOf(context).clamp(1, 3);

  @override
  void didUpdateWidget(_Streets old) {
    super.didUpdateWidget(old);
    if (!listEquals(old.pins, widget.pins)) unawaited(_showPins());
    if (old.camera != widget.camera) unawaited(_travel());
  }

  void _onCreated(MapLibreMapController map) {
    _map = map;
    map.onFeatureTapped.add((_, _, id, _, _) => widget.onChoose(id));
    map.onFeatureHover.add((_, _, id, _, event) {
      if (!mounted) return;
      final highlight = ref.read(highlightedBuildingProvider.notifier);
      event == HoverEventType.leave ? highlight.hide(id) : highlight.show(id);
    });
    if (kIsWeb) unawaited(_addLayersEarly());
  }

  /// In a browser the package calls a style loaded only once every street has come. The prices need
  /// not wait for the streets, so this looks for the layers of the style itself.
  Future<void> _addLayersEarly() async {
    while (mounted && !_hasAskedForLayers) {
      if (await _hasStyle()) return _addLayers();
      await Future<void>.delayed(const Duration(milliseconds: 50));
    }
  }

  Future<bool> _hasStyle() async {
    try {
      return (await _map!.getLayerIds()).contains(kTopLayer);
    } on Object {
      // The map library throws its own kind of error while there is no style to ask.
      return false;
    }
  }

  Future<void> _addLayers() async {
    if (_hasAskedForLayers) return;
    _hasAskedForLayers = true;
    final map = _map!;
    final size = 1 / _pixelRatio;
    await map.addGeoJsonSource(_source, _featuresOf(const []), promoteId: 'id');
    // Where prices would cover each other, the building with fewer homes is only a dot.
    await map.addCircleLayer(
      _source,
      'price-dots',
      CircleLayerProperties(
        circleRadius: 6,
        circleColor: hexOf(kNavy),
        circleStrokeColor: hexOf(kPaper),
        circleStrokeWidth: 2,
      ),
    );
    await map.addSymbolLayer(
      _source,
      'price-pins',
      SymbolLayerProperties(
        iconImage: _imageOf(isLit: false),
        iconSize: size,
        symbolSortKey: ['get', 'order'],
      ),
    );
    await map.addSymbolLayer(
      _source,
      _lit,
      SymbolLayerProperties(
        iconImage: _imageOf(isLit: true),
        iconSize: size,
        iconAllowOverlap: true,
        iconIgnorePlacement: true,
      ),
      filter: _only(ref.read(highlightedBuildingProvider)),
      enableInteraction: false,
    );
    if (!mounted) return;
    _isReady = true;
    await _showPins();
  }

  /// The name of the picture of a price, worked out by the map for each building.
  static List<Object> _imageOf({required bool isLit}) => [
    'concat',
    if (isLit) 'lit ' else 'price ',
    ['get', 'price'],
  ];

  static List<Object> _only(String? buildingId) => [
    '==',
    ['get', 'id'],
    buildingId ?? '',
  ];

  Future<void> _showPins() async {
    final map = _map;
    if (map == null || !_isReady) return;
    final pins = widget.pins;
    final (style, pixelRatio) = (context.smallStrongText.tabular, _pixelRatio);
    await Future.wait([
      for (final price in {for (final pin in pins) pin.price})
        for (final isLit in [false, true])
          if (_drawn.add('${isLit ? 'lit' : 'price'} $price'))
            drawPricePin(price, style: style, pixelRatio: pixelRatio, isLit: isLit).then(
              (picture) => map.isDisposed
                  ? null
                  : map.addImage('${isLit ? 'lit' : 'price'} $price', picture),
            ),
    ]);
    // Another search may have come in while the pictures were drawn.
    if (!mounted || !listEquals(pins, widget.pins)) return;
    await map.setGeoJsonSource(_source, _featuresOf(pins));
  }

  static Json _featuresOf(List<_Pin> pins) => {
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

  Future<void> _travel() async {
    final map = _map;
    if (map == null) return;
    final update = CameraUpdate.newCameraPosition(_positionOf(widget.camera));
    await (context.prefersReducedMotion
        ? map.moveCamera(update)
        : map.animateCamera(update, duration: kMotionTravel));
  }

  static CameraPosition _positionOf(MapCamera camera) =>
      CameraPosition(target: LatLng(camera.centre.lat, camera.centre.lon), zoom: camera.zoom);

  @override
  Widget build(BuildContext context) {
    ref.listen(highlightedBuildingProvider, (_, buildingId) {
      if (_isReady) unawaited(_map!.setFilter(_lit, _only(buildingId)));
    });
    return Listener(
      // A wheel over the map zooms it, so the page must stay where it is.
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
            initialCameraPosition: _positionOf(widget.camera),
            gestureRecognizers: _everyGesture,
            compassEnabled: false,
            dragEnabled: false,
            onMapCreated: _onCreated,
            onStyleLoadedCallback: () => unawaited(_addLayers()),
          ),
        ),
      ),
    );
  }
}
