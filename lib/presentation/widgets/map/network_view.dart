import 'dart:math' as math;
import 'dart:ui';

import '../../../core/utils/geo.dart';
import '../../../domain/models/place.dart';

/// The real positions of the stations on a flat drawing, north up and to scale.
class NetworkLayout {
  factory NetworkLayout.of(CityMap map) {
    final positions = [for (final station in map.stations.values) station.position];
    final north = positions.map((position) => position.lat).reduce(math.max);
    final south = positions.map((position) => position.lat).reduce(math.min);
    final west = positions.map((position) => position.lon).reduce(math.min);
    final east = positions.map((position) => position.lon).reduce(math.max);
    // A degree of longitude is shorter than one of latitude away from the equator.
    final narrowing = math.cos(north * math.pi / 180);
    final scale = (_width - _margin * 2) / math.max((east - west) * narrowing, _least);

    Offset place(GeoPoint position) => Offset(
      _margin + (position.lon - west) * narrowing * scale,
      _margin + (north - position.lat) * scale,
    );
    return NetworkLayout._(
      size: Size(_width, _margin * 2 + (north - south) * scale),
      points: {for (final station in map.stations.values) station.id: place(station.position)},
    );
  }

  const NetworkLayout._({required this.size, required this.points});

  static const double _width = 1000;
  static const double _margin = 40;

  /// A line that runs straight north still needs a width.
  static const double _least = 0.001;

  final Size size;

  /// Where each station is, by its id.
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

/// Where the drawing lies in its frame: as large as it fits, and in the middle.
class DrawingFit {
  DrawingFit(NetworkLayout layout, Size frame)
    : scale = math.min(frame.width / layout.size.width, frame.height / layout.size.height) {
    corner = frame.center(Offset.zero) - layout.size.center(Offset.zero) * scale;
  }

  final double scale;
  late final Offset corner;

  Offset toDrawing(Offset position) => (position - corner) / scale;
}

/// Which part of the network fills the drawing: the point at its corner, and how enlarged it is.
class NetworkView {
  const NetworkView({required this.zoom, required this.corner});

  /// Moves in on some stations, with room around them for their names.
  factory NetworkView.around(NetworkLayout layout, Iterable<String> stationIds) {
    final inside = [for (final id in stationIds) ?layout.points[id]];
    if (inside.isEmpty) return whole;
    final area = inside
        .map((point) => point & Size.zero)
        .reduce((area, point) => area.expandToInclude(point));

    final Size(:width, :height) = layout.size;
    final zoom = [
      _chosenZoom,
      width * _share / math.max(area.width, 1),
      height * _share / math.max(area.height, 1),
    ].reduce(math.min).clamp(1.0, _chosenZoom);

    // Never past the edge of the drawing, where there is nothing to see.
    double keep(double corner, double size) => corner.clamp(0.0, size - size / zoom);
    return NetworkView(
      zoom: zoom,
      corner: Offset(
        keep(area.center.dx - width / zoom / 2, width),
        keep(area.center.dy - height / zoom / 2, height),
      ),
    );
  }

  /// The view that keeps the point [held] of the network at the point [at] of the drawing.
  ///
  /// Dragging changes where the fingers are and pinching how close it is, and either way what they
  /// took hold of stays under them.
  factory NetworkView.holding(
    NetworkLayout layout, {
    required double closeness,
    required Offset held,
    required Offset at,
  }) {
    final zoom = closeness.clamp(1.0, _mostZoom);
    final slack = _slack * math.min(zoom - 1, 1);
    double keep(double corner, double size) {
      final spare = size / zoom * slack;
      return corner.clamp(-spare, size - size / zoom + spare);
    }

    return NetworkView(
      zoom: zoom,
      corner: Offset(
        keep(held.dx - at.dx / zoom, layout.size.width),
        keep(held.dy - at.dy / zoom, layout.size.height),
      ),
    );
  }

  static const NetworkView whole = NetworkView(zoom: 1, corner: Offset.zero);

  /// How close a choice of station goes, and how close someone can go by hand.
  static const double _chosenZoom = 5;
  static const double _mostZoom = 9;

  /// The part of the drawing that the stations take up. The rest is for their names.
  static const double _share = 0.62;

  /// How far the edge of the network can be pulled in, as a share of the drawing.
  static const double _slack = 0.2;

  final double zoom;
  final Offset corner;

  bool get isWhole => zoom == 1;

  /// The point of the network at a point of the drawing.
  Offset toNetwork(Offset at) => corner + at / zoom;

  /// The point of the drawing where a point of the network lies.
  Offset toDrawing(Offset point) => (point - corner) * zoom;

  static NetworkView lerp(NetworkView from, NetworkView to, double t) {
    final zoom = lerpDouble(from.zoom, to.zoom, t)!;
    // The shift on the drawing is what moves evenly, not the point at the corner.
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
