import 'dart:math' as math;

import 'package:flutter/animation.dart';
import 'package:flutter/rendering.dart';

import '../../../core/constants/constant_colors.dart';
import '../../../core/utils/lightness.dart';
import '../../../domain/models/place.dart';
import 'network_labels.dart';
import 'network_view.dart';

/// Line color, lightened if needed to be readable on navy.
Color lineColorOnNavy(String hex) => withLeastLightness(colorFromHex(hex), 0.62);

/// Animates the reachable area from one selection to the next.
class ReachChange {
  const ReachChange({required this.from, required this.to, required this.elapsed});

  /// Each stop lights up [_delayPerStop] ms after the previous one and takes [_fadeDuration] ms.
  static const double _delayPerStop = 70;
  static const double _fadeDuration = 280;

  final Map<String, int> from;

  /// Reachable stations and how many stops away they are.
  final Map<String, int> to;

  /// Milliseconds since the selection changed.
  final double elapsed;

  static Duration durationFor(int stops) =>
      Duration(milliseconds: (_fadeDuration + _delayPerStop * stops).round());

  /// Brightness of the track between two stations, from 0 to 1.
  double lightOf(String one, String other) {
    final wasLit = from.containsKey(one) && from.containsKey(other);
    final (near, far) = (to[one], to[other]);
    if (near == null || far == null) return wasLit ? 1 - _progressAt(0) : 0;
    return wasLit ? 1 : _progressAt(math.min(near, far));
  }

  double _progressAt(int stops) =>
      Curves.ease.transform(((elapsed - stops * _delayPerStop) / _fadeDuration).clamp(0.0, 1.0));
}

/// Draws the transit network and highlights the reachable part.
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

  /// Width of the edge fade, relative to the frame.
  static const double _fadeExtent = 0.07;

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
    // Everything below is in layout coordinates, which are 1000 units wide on any screen.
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
    // Fade out lines that continue past the edge, so they don't look like a terminus.
    if (!view.isWhole) _paintFade(canvas, size);
    canvas.restore();
  }

  void _paintTracks(Canvas canvas, double scale) {
    final baseAlpha = view.isWhole ? 0.9 : 0.6;
    final segments = [
      for (final (:from, :to, :line) in map.tracks)
        (from: from.id, to: to.id, line: line, light: reach.lightOf(from.id, to.id)),
    ]..sort((a, b) => a.light.compareTo(b.light));

    for (final (:from, :to, :line, :light) in segments) {
      final width = line == null ? 1.5 : 3.5 + 2.5 * light;
      final color = line == null ? kAlabasterMuted : lineColorOnNavy(line.colour);
      canvas.drawLine(
        view.toDrawing(layout.points[from]!),
        view.toDrawing(layout.points[to]!),
        Paint()
          ..color = color.withValues(alpha: baseAlpha + (1 - baseAlpha) * light)
          // Stroke width is in screen pixels, so lines stay visible on phones.
          ..strokeWidth = width / scale
          ..strokeCap = StrokeCap.round,
      );
    }
  }

  void _paintStations(Canvas canvas) {
    final (navy, lit, dimmed) = (
      Paint()..color = kNavy,
      Paint()..color = kAlabaster,
      Paint()..color = kAlabasterMuted,
    );
    for (final (:id, name: _, :homes) in stations) {
      final point = view.toDrawing(layout.points[id]!);
      if (!reach.to.containsKey(id)) {
        canvas.drawCircle(point, 4, dimmed);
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
    final (side, end) = (width * _fadeExtent, height * _fadeExtent);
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
  bool shouldRepaint(NetworkPainter oldDelegate) =>
      oldDelegate.layout != layout ||
      oldDelegate.view != view ||
      oldDelegate.origin != origin ||
      oldDelegate.stations != stations ||
      oldDelegate.reach.to != reach.to ||
      oldDelegate.reach.elapsed != reach.elapsed ||
      oldDelegate.labels != labels ||
      oldDelegate.labelOpacity != labelOpacity;
}
