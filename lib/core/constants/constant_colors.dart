import 'package:flutter/material.dart';

// Next Key palette: navy, bronze and alabaster. Hex values belong in this file only.

/// Body text, solid buttons, footer.
const Color kNavy = Color(0xFF161C23);

/// Panels and dividers on a navy background.
const Color kNavyRaised = Color(0xFF232B34);
const Color kNavyRule = Color(0xFF3D4751);

/// Primary action, logo and large marks. Fails contrast as text on alabaster, use [kBronzeInk].
const Color kBronze = Color(0xFFA98A59);

/// Bronze for text on alabaster.
const Color kBronzeInk = Color(0xFF775E37);

/// Bronze for text on navy.
const Color kBronzeLight = Color(0xFFD9BF94);

/// Page background.
const Color kAlabaster = Color(0xFFF6F5F0);

/// Cards, fields and anything else raised above the page.
const Color kPaper = Color(0xFFFFFFFF);

/// Placeholder fill for missing photos and drawings.
const Color kLinen = Color(0xFFE9E6DD);

/// Secondary text.
const Color kNavyMuted = Color(0xFF565B60);

/// Secondary text on navy.
const Color kAlabasterMuted = Color(0xFFB4B8BB);

/// Control borders.
const Color kOutline = Color(0xFF85888A);

/// Hairlines and card borders.
const Color kRule = Color(0xFFD9D8D5);

/// Reserved for "confirmed available". Don't use it for anything else.
const Color kLamp = Color(0xFFFFC247);

/// LINE's brand green. Only for their logo.
const Color kLineGreen = Color(0xFF06C755);

/// Street map fills.
const Color kMapLand = Color(0xFFECE9E1);
const Color kMapPark = Color(0xFFDEDFD0);
const Color kMapWater = Color(0xFFC6CCCB);

const Color kError = Color(0xFFB3261E);
const Color kTransparent = Color(0x00000000);

/// Formats a color for a map style or an SVG, e.g. `#161C23`.
String hexOf(Color color) =>
    '#${(color.toARGB32() & 0xFFFFFF).toRadixString(16).padLeft(6, '0').toUpperCase()}';

/// Parses an API color such as `#65B724`.
Color colorFromHex(String hex, {Color fallback = kLinen}) {
  final value = int.tryParse(hex.replaceFirst('#', ''), radix: 16);
  return value == null || hex.length != 7 ? fallback : Color(0xFF000000 | value);
}
