import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../core/config/brand.dart';
import '../../../core/constants/constant_colors.dart';

/// The drawings made for Next Key. Material icons cover everything else.
enum AppGlyph {
  bedrooms(
    20,
    20,
    'M2 4v13M2 14h16v3M18 14v-3a3 3 0 0 0-3-3H8v6M5 8.5a1.5 1.5 0 1 0 0 .01',
    strokeWidth: 1.5,
  ),
  bathrooms(
    20,
    20,
    'M2 10h16v2a4 4 0 0 1-4 4H6a4 4 0 0 1-4-4ZM5 16v2M15 16v2M5 10V4.5a2 2 0 0 1 4 0',
    strokeWidth: 1.5,
  ),
  size(20, 20, 'M3 3h14v14H3ZM7 3v3M11 3v3M3 9h3M3 13h3', strokeWidth: 1.5),
  floor(20, 20, 'M2 17h4v-4h4V9h4V5h4', strokeWidth: 1.5),
  globe(
    22,
    22,
    'M11 2a9 9 0 1 0 0 18 9 9 0 0 0 0-18ZM2 11h18M11 2c-5 5-5 13 0 18M11 2c5 5 5 13 0 18',
    strokeWidth: 1.6,
  ),
  person(
    22,
    22,
    'M3 20c.6-4.4 3.8-6.5 8-6.5s7.4 2.1 8 6.5M11 10.5a4.2 4.2 0 1 0 0-8.5 4.2 4.2 0 0 0 0 8.5Z',
    strokeWidth: 1.8,
  ),
  check(12, 10, 'm1 5 3.5 3.5L11 1.5', strokeWidth: 2),
  cross(10, 10, 'm1 1 8 8M9 1 1 9', strokeWidth: 1.7),

  /// Up and down, on the knob of the lift.
  ride(12, 20, 'm1 7 5-5 5 5M1 13l5 5 5-5', strokeWidth: 2),
  heart(22, 20, _heart, strokeWidth: 1.8),
  heartFilled(22, 20, _heart, strokeWidth: 1.8, isFilled: true),
  chevron(12, 8, 'm1 1 5 5 5-5', strokeWidth: 1.8),

  /// The keyhole from the logo.
  keyhole(24, 48, 'M6.5 21.7a11.5 11.5 0 1 1 11 0L22 47.5H2Z', isFilled: true);

  const AppGlyph(this.width, this.height, this.path, {this.strokeWidth, this.isFilled = false});

  static const String _heart =
      'M11 18 3.2 10.3a4.6 4.6 0 0 1 6.5-6.5L11 5.1l1.3-1.3a4.6 4.6 0 0 1 6.5 6.5Z';

  final double width;
  final double height;
  final String path;
  final double? strokeWidth;
  final bool isFilled;
}

class GlyphIcon extends StatelessWidget {
  const GlyphIcon(this.glyph, {super.key, required this.height, this.color = kNavy, this.fill});

  final AppGlyph glyph;
  final double height;

  /// The lines, and what they enclose unless there is a [fill].
  final Color color;
  final Color? fill;

  @override
  Widget build(BuildContext context) {
    final AppGlyph(:width, height: viewHeight, :path, :strokeWidth, :isFilled) = glyph;
    final inside = isFilled ? _hex(fill ?? color) : 'none';
    final line = strokeWidth == null
        ? ''
        : 'stroke="${_hex(color)}" stroke-width="$strokeWidth" '
              'stroke-linecap="round" stroke-linejoin="round"';
    return SvgPicture.string(
      '<svg viewBox="0 0 $width $viewHeight"><path d="$path" fill="$inside" $line/></svg>',
      width: height * width / viewHeight,
      height: height,
      excludeFromSemantics: true,
    );
  }
}

String _hex(Color color) => '#${(color.toARGB32() & 0xFFFFFF).toRadixString(16).padLeft(6, '0')}';

/// The NK mark. Bronze on any surface.
class BrandMark extends StatelessWidget {
  const BrandMark({super.key, required this.height});

  static const String _path =
      'M0 0h29l263 302 64-74L187 33h-12v96l-33-39V0h61l175 202L554 0h217L488 328l283 326H554L464 '
      '551V393l33 38v107l73 83h128L379 254l-86 97v241L174 654H0ZM33 56v565h109V221l33 38v357l85-44'
      'V338l9-10ZM401 228 570 33h128L465 302ZM358 446a44.5 44.5 0 1 1 42 0l17 98h-77Z';

  final double height;

  @override
  Widget build(BuildContext context) {
    return SvgPicture.string(
      '<svg viewBox="0 0 771 654"><path fill-rule="evenodd" fill="${_hex(kBronze)}" d="$_path"/></svg>',
      width: height * 771 / 654,
      height: height,
      semanticsLabel: kBrandName,
    );
  }
}

class Wordmark extends StatelessWidget {
  const Wordmark({super.key, required this.height, this.color = kNavy});

  static const String _path =
      'M0 0h18l83 104V0h12v138h-12L12 27v111H0ZM159 0h89v11h-67v50h55v11h-55v55h70v11h-92Z'
      'M277 0h27l36 54L378 0h15l-46 64 52 74h-26l-41-58-40 58h-16l49-68ZM417 0h114v11h-46v127h-22V11'
      'h-46ZM626 0h22v72l67-72h18l-56 58 64 80h-28l-51-65-14 15v50h-22ZM771 0h89v11h-67v50h55v11h-55'
      'v55h70v11h-92ZM886 0h25l42 69 41-69h15l-50 81v57h-22V82Z';

  final double height;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return SvgPicture.string(
      '<svg viewBox="0 0 1009 138"><path fill="${_hex(color)}" d="$_path"/></svg>',
      width: height * 1009 / 138,
      height: height,
      excludeFromSemantics: true,
    );
  }
}

/// Their green speech bubble, which people look for by its colour.
class LineMark extends StatelessWidget {
  const LineMark({super.key, this.width = 24});

  final double width;

  @override
  Widget build(BuildContext context) {
    return SvgPicture.string(
      '<svg viewBox="0 0 24 22"><path fill="${_hex(kLineGreen)}" d="M12 1C5.9 1 1 4.9 1 9.7c0 4.3 '
      '3.9 7.9 9.2 8.6-.1 1.1-.5 2.1-1.1 3 3.3-.7 6-2.3 8.3-4.5C21 15 23 12.5 23 9.7 23 4.9 18.1 1 '
      '12 1Z"/><path d="M7.5 9.8h.01M12 9.8h.01M16.5 9.8h.01" stroke="${_hex(kPaper)}" '
      'stroke-width="2.6" stroke-linecap="round"/></svg>',
      width: width,
      height: width * 22 / 24,
      excludeFromSemantics: true,
    );
  }
}
