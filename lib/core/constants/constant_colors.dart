import 'package:flutter/material.dart';

// The palette of Next Key: navy, bronze and alabaster. No other file holds a hex value.

/// Text, solid buttons and the footer.
const Color kNavy = Color(0xFF161C23);

/// Panels and rules that sit on navy.
const Color kNavyRaised = Color(0xFF232B34);
const Color kNavyRule = Color(0xFF3D4751);

/// The one main action of a page, the logo and large marks. Too faint for text on alabaster.
const Color kBronze = Color(0xFFA98A59);

/// The same hue, dark enough for text on alabaster.
const Color kBronzeInk = Color(0xFF775E37);

/// The same hue again, light enough for text on navy.
const Color kBronzeLight = Color(0xFFD9BF94);

/// The page.
const Color kAlabaster = Color(0xFFF6F5F0);

/// Cards, fields and anything else that lies on top of the page.
const Color kPaper = Color(0xFFFFFFFF);

/// One step down from alabaster: missing photos and drawings.
const Color kLinen = Color(0xFFE9E6DD);

/// Quiet text.
const Color kNavyMuted = Color(0xFF565B60);

/// Quiet text on navy.
const Color kAlabasterMuted = Color(0xFFB4B8BB);

/// The edge of a control.
const Color kOutline = Color(0xFF85888A);

/// Hairlines and the edge of a card.
const Color kRule = Color(0xFFD9D8D5);

/// Means "confirmed available" and nothing else.
const Color kLamp = Color(0xFFFFC247);

/// The mark of LINE. Never text, and never anything else.
const Color kLineGreen = Color(0xFF06C755);

/// The ground of the street map.
const Color kMapLand = Color(0xFFECE9E1);
const Color kMapPark = Color(0xFFDEDFD0);
const Color kMapWater = Color(0xFFC6CCCB);

const Color kError = Color(0xFFB3261E);
const Color kTransparent = Color(0x00000000);

/// Writes a colour as a map style wants it.
String hexOf(Color color) =>
    '#${(color.toARGB32() & 0xFFFFFF).toRadixString(16).padLeft(6, '0').toUpperCase()}';

/// Reads `#65B724`, as the API writes colours.
Color colorFromHex(String hex, {Color fallback = kLinen}) {
  final value = int.tryParse(hex.replaceFirst('#', ''), radix: 16);
  return value == null || hex.length != 7 ? fallback : Color(0xFF000000 | value);
}
