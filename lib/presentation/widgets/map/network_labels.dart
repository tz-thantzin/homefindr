import 'package:flutter/painting.dart';

import '../../../core/constants/constant_colors.dart';
import 'network_view.dart';

/// What the map needs to draw a station. `homes` determines the dot size.
typedef NetworkStation = ({String id, String name, int homes});

/// Station names laid out for one zoom level. Panning just translates them, so there's no need to
/// lay them out again.
class NetworkLabels {
  NetworkLabels._(this._labels);

  /// Places each name to the right or left of its station and skips any that would overlap.
  /// Stations closest to [origin] get priority.
  factory NetworkLabels.place({
    required NetworkLayout layout,
    required double zoom,
    required List<NetworkStation> stations,
    required Map<String, int> reached,
    required String origin,
    required TextStyle style,
    required bool isCompact,

    /// Names of stations inside these bounds have to stay inside. The rest are placed freely, ready
    /// for when the user pans to them.
    required ({double left, double right}) bounds,
  }) {
    final occupied = [
      for (final point in layout.points.values)
        Rect.fromCenter(center: point * zoom, width: _dotSize, height: _dotSize),
    ];
    int distanceOf(NetworkStation station) => reached[station.id] ?? stations.length;
    final candidates = [
      for (final station in stations)
        if (zoom >= _showAllZoom || reached.containsKey(station.id)) station,
    ]..sort((a, b) => distanceOf(a).compareTo(distanceOf(b)));

    final labels = <_Label>[];
    for (final (:id, :name, homes: _) in candidates) {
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
      final rect = _findFreeRect(layout.points[id]! * zoom, label.size, bounds, occupied);
      if (rect == null) {
        label.dispose();
        continue;
      }
      occupied.add(rect);
      labels.add(label..corner = rect.topLeft);
    }
    return NetworkLabels._(labels);
  }

  /// From this zoom on there's enough room to label unreachable stations too.
  static const double _showAllZoom = 2;
  static const double _dotSize = 24;
  static const double _gap = 32;

  final List<_Label> _labels;

  static Rect? _findFreeRect(
    Offset point,
    Size size,
    ({double left, double right}) bounds,
    List<Rect> occupied,
  ) {
    final isInside = point.dx >= bounds.left && point.dx <= bounds.right;
    for (final left in [point.dx + _gap, point.dx - _gap - size.width]) {
      final rect = Offset(left, point.dy - size.height / 2) & size;
      final isClipped = isInside && (rect.left < bounds.left || rect.right > bounds.right);
      if (!isClipped && !occupied.any(rect.overlaps)) return rect;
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

/// Station name with a navy outline to keep it readable on top of the lines.
class _Label {
  _Label(String name, TextStyle style, Color color)
    : _fill = _createPainter(name, style.copyWith(color: color)),
      _outline = _createPainter(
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

  final TextPainter _fill;
  final TextPainter _outline;
  Offset corner = Offset.zero;

  Size get size => _fill.size;

  static TextPainter _createPainter(String name, TextStyle style) => TextPainter(
    text: TextSpan(text: name, style: style),
    textDirection: TextDirection.ltr,
  )..layout();

  void paint(Canvas canvas) {
    _outline.paint(canvas, corner);
    _fill.paint(canvas, corner);
  }

  void dispose() {
    _fill.dispose();
    _outline.dispose();
  }
}
