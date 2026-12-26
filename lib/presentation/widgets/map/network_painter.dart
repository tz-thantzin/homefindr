import 'dart:math' as math;

import 'package:flutter/animation.dart';
import 'package:flutter/rendering.dart';

import '../../../core/constants/constant_colors.dart';
import '../../../core/utils/lightness.dart';
import '../../../domain/models/place.dart';
import 'network_labels.dart';
import 'network_view.dart';

/// The signs of some lines are too dark for navy. The hue stays, and the light goes up.
Color lineColorOnNavy(String hex) => withLeastLightness(colorFromHex(hex), 0.62);

/// How the reach of a ride grows from the one before it.
class ReachChange {
  const ReachChange({required this.from, required this.to, required this.elapsed});

  /// The ride spreads out one stop after another, each this much later than the last.
  static const double _delay = 70;
  static const double _length = 280;

  final Map<String, int> from;

  /// How many stops away each station within reach is.
  final Map<String, int> to;

  /// Milliseconds since the choice.
  final double elapsed;

  static Duration durationFor(int stops) =>
      Duration(milliseconds: (_length + _delay * stops).round());

  /// From 0, which is dark, to 1 for the rails between two stations.
  double lightOf(String one, String other) {
    final wasLit = from.containsKey(one) && from.containsKey(other);
    final (near, far) = (to[one], to[other]);
    if (near == null || far == null) return wasLit ? 1 - _share(0) : 0;
    return wasLit ? 1 : _share(math.min(near, far));
  }

  double _share(int stops) =>
      Curves.ease.transform(((elapsed - stops * _delay) / _length).clamp(0.0, 1.0));
}

/// The network on navy, with the part within reach lit up.
class NetworkPainter extends CustomPainter {
  const NetworkPainter({
    required this.map,
    required this.layout,
    required this.view,
    required this.stations,
    required this.reach,
    required this.origin,
    required this.labels,
    required this.labelOpacity,
  });

  /// The part of the frame that fades out at each edge.
  static const double _fade = 0.07;

  final CityMap map;
  final NetworkLayout layout;
  final NetworkView view;
  final List<NetworkStation> stations;
  final ReachChange reach;
  final String origin;
  final NetworkLabels? labels;
  final double labelOpacity;

  @override
  void paint(Canvas canvas, Size size) {
    // Every number below is one of the drawing, which is a thousand wide on any screen.
    final fit = DrawingFit(layout, size);
    canvas
      ..save()
      ..clipRect(Offset.zero & size)
      ..save()
      ..translate(fit.corner.dx, fit.corner.dy)
      ..scale(fit.scale);
    _paintTracks(canvas, fit.scale);
    _paintStations(canvas);
    _paintLabels(canvas);
    canvas.restore();
    // Lines that go on past the edge fade out, so that no one takes the edge for a terminus.
    if (!view.isWhole) _paintFade(canvas, size);
    canvas.restore();
  }

  void _paintTracks(Canvas canvas, double scale) {
    final resting = view.isWhole ? 0.9 : 0.6;
    final segments = [
      for (final (:from, :to, :line) in map.tracks)
        (from: from.id, to: to.id, line: line, light: reach.lightOf(from.id, to.id)),
    ]..sort((one, other) => one.light.compareTo(other.light));

    for (final (:from, :to, :line, :light) in segments) {
      final width = line == null ? 1.5 : 3.5 + 2.5 * light;
      final color = line == null ? kAlabasterMuted : lineColorOnNavy(line.colour);
      canvas.drawLine(
        view.toDrawing(layout.points[from]!),
        view.toDrawing(layout.points[to]!),
        Paint()
          ..color = color.withValues(alpha: resting + (1 - resting) * light)
          // The width is one of the screen, so that a line stays a line on a phone.
          ..strokeWidth = width / scale
          ..strokeCap = StrokeCap.round,
      );
    }
  }

  void _paintStations(Canvas canvas) {
    final (navy, lit, quiet) = (
      Paint()..color = kNavy,
      Paint()..color = kAlabaster,
      Paint()..color = kAlabasterMuted,
    );
    for (final (:id, name: _, :homes) in stations) {
      final point = view.toDrawing(layout.points[id]!);
      if (!reach.to.containsKey(id)) {
        canvas.drawCircle(point, 4, quiet);
        continue;
      }
      final radius = _dotSize(homes);
      canvas
        ..drawCircle(point, radius + 2, navy)
        ..drawCircle(point, radius - 2, lit);
    }
    final start = layout.points[origin];
    if (start == null) return;
    canvas.drawCircle(
      view.toDrawing(start),
      24,
      Paint()
        ..color = kAlabaster
        ..style = PaintingStyle.stroke
        ..strokeWidth = 4,
    );
  }

  double _dotSize(int homes) =>
      5 + [math.sqrt(homes) * 2, 3 + (view.zoom - 1) * 8, 11.0].reduce(math.min);

  void _paintLabels(Canvas canvas) {
    final labels = this.labels;
    if (labels == null || labelOpacity == 0) return;
    final shift = -view.corner * view.zoom;
    if (labelOpacity == 1) {
      canvas.save();
    } else {
      canvas.saveLayer(null, Paint()..color = kNavy.withValues(alpha: labelOpacity));
    }
    canvas.translate(shift.dx, shift.dy);
    labels.paint(canvas);
    canvas.restore();
  }

  void _paintFade(Canvas canvas, Size size) {
    final Size(:width, :height) = size;
    final (side, end) = (width * _fade, height * _fade);
    for (final (edge, inwards) in [
      (Rect.fromLTWH(0, 0, side, height), Alignment.centerLeft),
      (Rect.fromLTWH(width - side, 0, side, height), Alignment.centerRight),
      (Rect.fromLTWH(0, 0, width, end), Alignment.topCenter),
      (Rect.fromLTWH(0, height - end, width, end), Alignment.bottomCenter),
    ]) {
      final fade = LinearGradient(
        begin: inwards,
        end: -inwards,
        colors: [kNavy, kNavy.withValues(alpha: 0)],
      );
      canvas.drawRect(edge.inflate(1), Paint()..shader = fade.createShader(edge));
    }
  }

  @override
  bool shouldRepaint(NetworkPainter old) =>
      old.layout != layout ||
      old.view != view ||
      old.origin != origin ||
      old.stations != stations ||
      old.reach.to != reach.to ||
      old.reach.elapsed != reach.elapsed ||
      old.labels != labels ||
      old.labelOpacity != labelOpacity;
}
