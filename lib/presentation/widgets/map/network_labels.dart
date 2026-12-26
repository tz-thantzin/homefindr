import 'package:flutter/painting.dart';

import '../../../core/constants/constant_colors.dart';
import 'network_view.dart';

/// Names the stations and says how large a dot each one gets.
typedef NetworkStation = ({String id, String name, int homes});

/// The names of the stations at one zoom. Dragging moves them as one piece, so they are laid out
/// once for all of it.
class NetworkLabels {
  NetworkLabels._(this._labels);

  /// Names go right or left of their station. One that would cover an earlier one is left out, so
  /// the stations nearest to [origin] come first.
  factory NetworkLabels.place({
    required NetworkLayout layout,
    required double zoom,
    required List<NetworkStation> stations,
    required Map<String, int> reached,
    required String origin,
    required TextStyle style,
    required bool isCompact,

    /// A station between these two keeps its name between them. Those outside have a name too, for
    /// when they are dragged in.
    required ({double left, double right}) bounds,
  }) {
    final taken = [
      for (final point in layout.points.values)
        Rect.fromCenter(center: point * zoom, width: _dot, height: _dot),
    ];
    int distanceOf(NetworkStation station) => reached[station.id] ?? stations.length;
    final named = [
      for (final station in stations)
        if (zoom >= _roomy || reached.containsKey(station.id)) station,
    ]..sort((one, other) => distanceOf(one).compareTo(distanceOf(other)));

    final labels = <_Label>[];
    for (final (:id, :name, homes: _) in named) {
      final isOrigin = id == origin;
      final label = _Label(
        name,
        style.copyWith(
          fontSize: isOrigin ? 38 : (isCompact ? 34 : 28),
          fontWeight: isOrigin ? FontWeight.w600 : FontWeight.w400,
          height: 1.2,
        ),
        reached.containsKey(id) ? kAlabaster : kAlabasterMuted,
      );
      final spot = _findSpot(layout.points[id]! * zoom, label.size, bounds, taken);
      if (spot == null) {
        label.dispose();
        continue;
      }
      taken.add(spot);
      labels.add(label..corner = spot.topLeft);
    }
    return NetworkLabels._(labels);
  }

  /// From here on there is room to name the stations that are out of reach as well.
  static const double _roomy = 2;
  static const double _dot = 24;
  static const double _gap = 32;

  final List<_Label> _labels;

  static Rect? _findSpot(
    Offset point,
    Size size,
    ({double left, double right}) bounds,
    List<Rect> taken,
  ) {
    final isInside = point.dx >= bounds.left && point.dx <= bounds.right;
    for (final left in [point.dx + _gap, point.dx - _gap - size.width]) {
      final spot = Offset(left, point.dy - size.height / 2) & size;
      final isCut = isInside && (spot.left < bounds.left || spot.right > bounds.right);
      if (!isCut && !taken.any(spot.overlaps)) return spot;
    }
    return null;
  }

  void paint(Canvas canvas) {
    for (final label in _labels) {
      label.paint(canvas);
    }
  }

  void dispose() {
    for (final label in _labels) {
      label.dispose();
    }
  }
}

/// A name with navy around its letters, so that a line behind it does not make it hard to read.
class _Label {
  _Label(String name, TextStyle style, Color color)
    : _letters = _layOut(name, style.copyWith(color: color)),
      _edge = _layOut(
        name,
        style.merge(
          TextStyle(
            foreground: Paint()
              ..color = kNavy
              ..style = PaintingStyle.stroke
              ..strokeWidth = 8
              ..strokeJoin = StrokeJoin.round,
          ),
        ),
      );

  final TextPainter _letters;
  final TextPainter _edge;
  Offset corner = Offset.zero;

  Size get size => _letters.size;

  static TextPainter _layOut(String name, TextStyle style) => TextPainter(
    text: TextSpan(text: name, style: style),
    textDirection: TextDirection.ltr,
  )..layout();

  void paint(Canvas canvas) {
    _edge.paint(canvas, corner);
    _letters.paint(canvas, corner);
  }

  void dispose() {
    _letters.dispose();
    _edge.dispose();
  }
}
