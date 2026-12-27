import 'dart:math' as math;
import 'dart:ui';

import 'package:flutter/foundation.dart';

import '../../../core/utils/geo.dart';
import '../../../domain/models/place.dart';

/// Station coordinates projected onto a flat canvas. North is up and distances are to scale.
class NetworkLayout {
  factory NetworkLayout.of(CityMap map) {
    final positions = [for (final station in map.stations.values) station.position];
    final north = positions.map((position) => position.lat).reduce(math.max);
    final south = positions.map((position) => position.lat).reduce(math.min);
    final west = positions.map((position) => position.lon).reduce(math.min);
    final east = positions.map((position) => position.lon).reduce(math.max);
    // Longitude degrees get shorter away from the equator.
    final lonScale = math.cos(north * math.pi / 180);
    final scale = (_width - _margin * 2) / math.max((east - west) * lonScale, _minSpan);

    Offset project(GeoPoint position) => Offset(
      _margin + (position.lon - west) * lonScale * scale,
      _margin + (north - position.lat) * scale,
    );
    return NetworkLayout._(
      size: Size(_width, _margin * 2 + (north - south) * scale),
      points: {for (final station in map.stations.values) station.id: project(station.position)},
    );
  }

  const NetworkLayout._({required this.size, required this.points});

  static const double _width = 1000;
  static const double _margin = 40;

  /// Avoids dividing by zero for a line that runs straight north.
  static const double _minSpan = 0.001;

  final Size size;

  /// Station positions by ID.
  final Map<String, Offset> points;

  String nearestTo(Offset point) {
    return points.entries
        .reduce(
          (nearest, entry) =>
              (entry.value - point).distanceSquared < (nearest.value - point).distanceSquared
              ? entry
              : nearest,
        )
        .key;
  }
}

/// Scales the layout to fit its frame and centers it.
class DrawingFit {
  DrawingFit(NetworkLayout layout, Size frame)
    : scale = math.min(frame.width / layout.size.width, frame.height / layout.size.height) {
    corner = frame.center(Offset.zero) - layout.size.center(Offset.zero) * scale;
  }

  final double scale;
  late final Offset corner;

  Offset toDrawing(Offset position) => (position - corner) / scale;
}

/// Visible part of the network: zoom level and top-left corner.
@immutable
class NetworkView {
  const NetworkView({required this.zoom, required this.corner});

  /// Zooms in on the given stations and leaves room for their labels.
  factory NetworkView.around(NetworkLayout layout, Iterable<String> stationIds) {
    final inside = [for (final id in stationIds) ?layout.points[id]];
    if (inside.isEmpty) return whole;
    final area = inside
        .map((point) => point & Size.zero)
        .reduce((area, point) => area.expandToInclude(point));

    final Size(:width, :height) = layout.size;
    final zoom = [
      _maxSelectionZoom,
      width * _contentFraction / math.max(area.width, 1),
      height * _contentFraction / math.max(area.height, 1),
    ].reduce(math.min).clamp(1.0, _maxSelectionZoom);

    // Clamp to the edges of the layout.
    double clampCorner(double corner, double size) => corner.clamp(0.0, size - size / zoom);
    return NetworkView(
      zoom: zoom,
      corner: Offset(
        clampCorner(area.center.dx - width / zoom / 2, width),
        clampCorner(area.center.dy - height / zoom / 2, height),
      ),
    );
  }

  /// Zooms to [closeness] while keeping the network point [held] under the canvas point [at].
  ///
  /// Used for both panning and pinching, so whatever the user grabbed stays under their fingers.
  factory NetworkView.holding(
    NetworkLayout layout, {
    required double closeness,
    required Offset held,
    required Offset at,
  }) {
    final zoom = closeness.clamp(1.0, _maxZoom);
    final overscroll = _overscroll * math.min(zoom - 1, 1);
    double clampCorner(double corner, double size) {
      final extra = size / zoom * overscroll;
      return corner.clamp(-extra, size - size / zoom + extra);
    }

    return NetworkView(
      zoom: zoom,
      corner: Offset(
        clampCorner(held.dx - at.dx / zoom, layout.size.width),
        clampCorner(held.dy - at.dy / zoom, layout.size.height),
      ),
    );
  }

  static const NetworkView whole = NetworkView(zoom: 1, corner: Offset.zero);

  /// Max zoom for a selection, and max zoom by hand.
  static const double _maxSelectionZoom = 5;
  static const double _maxZoom = 9;

  /// Share of the canvas used by the stations. The rest is for labels.
  static const double _contentFraction = 0.62;

  /// How far the user can drag past the edge, relative to the canvas.
  static const double _overscroll = 0.2;

  final double zoom;
  final Offset corner;

  bool get isWhole => zoom == 1;

  /// Canvas to network coordinates.
  Offset toNetwork(Offset at) => corner + at / zoom;

  /// Network to canvas coordinates.
  Offset toDrawing(Offset point) => (point - corner) * zoom;

  static NetworkView lerp(NetworkView from, NetworkView to, double t) {
    final zoom = lerpDouble(from.zoom, to.zoom, t)!;
    // Interpolate the canvas offset, not the corner. Otherwise the motion isn't linear on screen.
    return NetworkView(
      zoom: zoom,
      corner: Offset.lerp(from.corner * from.zoom, to.corner * to.zoom, t)! / zoom,
    );
  }

  @override
  bool operator ==(Object other) =>
      other is NetworkView && other.zoom == zoom && other.corner == corner;

  @override
  int get hashCode => Object.hash(zoom, corner);
}
