import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/painting.dart';

import '../../../core/constants/constant_colors.dart';
import '../../../core/constants/constant_sizes.dart';

/// Renders a price pin to a PNG. The map can only display images, not widgets.
Future<Uint8List> drawPricePin(
  String price, {
  required TextStyle style,
  required double pixelRatio,
  bool isLit = false,
}) async {
  const border = 2.0;
  final scale = pixelRatio * (isLit ? 1.15 : 1);
  final text = TextPainter(
    text: TextSpan(
      text: price,
      style: style.copyWith(color: isLit ? kNavy : kAlabaster, height: 1.4),
    ),
    textDirection: TextDirection.ltr,
  )..layout();
  final size = Size(text.width + (s10 + border) * 2, text.height + (s2 + border) * 2);

  final recorder = ui.PictureRecorder();
  final canvas = Canvas(recorder)..scale(scale);
  final pill = RRect.fromRectAndRadius(Offset.zero & size, Radius.circular(size.height / 2));
  canvas
    ..drawRRect(pill, Paint()..color = kPaper)
    ..drawRRect(pill.deflate(border), Paint()..color = isLit ? kBronze : kNavy);
  text
    ..paint(canvas, const Offset(s10 + border, s2 + border))
    ..dispose();

  final picture = recorder.endRecording();
  final image = await picture.toImage((size.width * scale).ceil(), (size.height * scale).ceil());
  final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
  picture.dispose();
  image.dispose();
  return bytes!.buffer.asUint8List();
}
