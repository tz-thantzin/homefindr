import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:maplibre_gl/maplibre_gl.dart';

/// Stands in for the street map, which only runs in a browser or on a phone.
///
/// It keeps what the app puts on the map, and can press on it.
class FakeStreets extends MapLibrePlatform {
  FakeStreets._();

  /// The maps that were opened since [install].
  static final List<FakeStreets> opened = [];

  /// Every map from now on is a fake one.
  static void install() {
    opened.clear();
    MapLibrePlatform.createInstance = () {
      final streets = FakeStreets._();
      opened.add(streets);
      return streets;
    };
  }

  final Map<String, Map<String, dynamic>> sources = {};
  final Map<String, dynamic> filters = {};
  final Set<String> images = {};
  final List<CameraUpdate> travels = [];

  List<Map<String, dynamic>> get pins => [
    for (final feature in sources['prices']!['features'] as List)
      (feature as Map<String, dynamic>)['properties'] as Map<String, dynamic>,
  ];

  void press(String id) => onFeatureTappedPlatform(_eventAt(id));

  void hover(String id, {required bool isOver}) =>
      onFeatureHoverPlatform({..._eventAt(id), 'eventType': isOver ? 'enter' : 'leave'});

  static Map<String, dynamic> _eventAt(String id) => {
    'id': id,
    'layerId': 'price-pins',
    'point': const Point<double>(0, 0),
    'latLng': const LatLng(0, 0),
  };

  @override
  Future<void> initPlatform(int id) async {}

  @override
  Widget buildView(
    Map<String, dynamic> creationParams,
    OnPlatformViewCreatedCallback onPlatformViewCreated,
    Set<Factory<OneSequenceGestureRecognizer>>? gestureRecognizers,
  ) => _FakeView(
    onCreated: () {
      onPlatformViewCreated(0);
      Future.microtask(() => onMapStyleLoadedPlatform(null));
    },
  );

  @override
  Future<void> addGeoJsonSource(
    String sourceId,
    Map<String, dynamic> geojson, {
    String? promoteId,
  }) async => sources[sourceId] = geojson;

  @override
  Future<void> setGeoJsonSource(String sourceId, Map<String, dynamic> geojson) async =>
      sources[sourceId] = geojson;

  @override
  Future<void> addImage(String name, Uint8List bytes, [bool sdf = false]) async => images.add(name);

  @override
  Future<void> setFilter(String layerId, dynamic filter) async => filters[layerId] = filter;

  @override
  Future<bool?> animateCamera(CameraUpdate cameraUpdate, {Duration? duration}) async {
    travels.add(cameraUpdate);
    return true;
  }

  /// Everything else is asked of a real map only.
  @override
  dynamic noSuchMethod(Invocation invocation) => Future<void>.value();
}

class _FakeView extends StatefulWidget {
  const _FakeView({required this.onCreated});

  final VoidCallback onCreated;

  @override
  State<_FakeView> createState() => _FakeViewState();
}

class _FakeViewState extends State<_FakeView> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => widget.onCreated());
  }

  @override
  Widget build(BuildContext context) => const SizedBox.expand();
}
