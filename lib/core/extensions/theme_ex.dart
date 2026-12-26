import 'dart:ui' show clampDouble;

import 'package:flutter/material.dart';

import '../constants/constant_colors.dart';
import '../constants/constant_sizes.dart';
import 'context_ex.dart';

const String _headingFont = 'Fahkwang';
const String _bodyFont = 'Anuphan';

const FontWeight semiBold = FontWeight.w600;
const FontWeight medium = FontWeight.w500;

ThemeData buildTheme() {
  const body = TextStyle(
    fontFamily: _bodyFont,
    fontSize: 16,
    height: 1.5,
    // Material spaces its letters out, and Next Key does not.
    letterSpacing: 0,
    color: kNavy,
  );

  return ThemeData(
    fontFamily: _bodyFont,
    scaffoldBackgroundColor: kAlabaster,
    colorScheme: const ColorScheme.light(
      primary: kNavy,
      onPrimary: kAlabaster,
      secondary: kBronze,
      onSecondary: kNavy,
      surface: kPaper,
      onSurface: kNavy,
      onSurfaceVariant: kNavyMuted,
      outline: kOutline,
      outlineVariant: kRule,
      error: kError,
    ),
    textTheme: const TextTheme(bodyLarge: body, bodyMedium: body, titleMedium: body),
    dividerTheme: const DividerThemeData(color: kRule, space: 1, thickness: 1),
    splashFactory: NoSplash.splashFactory,
    highlightColor: kTransparent,
    hoverColor: kTransparent,
    textSelectionTheme: const TextSelectionThemeData(
      cursorColor: kNavy,
      selectionColor: kBronzeLight,
      selectionHandleColor: kBronze,
    ),
    sliderTheme: SliderThemeData(
      trackHeight: s4,
      thumbColor: kBronze,
      activeTrackColor: kNavy,
      inactiveTrackColor: kOutline,
      overlayColor: kBronze.withValues(alpha: 0.15),
      tickMarkShape: SliderTickMarkShape.noTickMark,
      thumbShape: const RoundSliderThumbShape(enabledThumbRadius: s12, elevation: 0),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: kPaper,
      hintStyle: body.copyWith(color: kOutline),
      contentPadding: const EdgeInsets.symmetric(horizontal: s16, vertical: s18),
      border: _fieldBorder(kOutline),
      enabledBorder: _fieldBorder(kOutline),
      focusedBorder: _fieldBorder(kNavy, width: s2),
      errorBorder: _fieldBorder(kError),
    ),
    tooltipTheme: TooltipThemeData(
      decoration: BoxDecoration(color: kNavy, borderRadius: BorderRadius.circular(kRadiusPhoto)),
      textStyle: body.copyWith(fontSize: tx14, color: kAlabaster),
    ),
  );
}

OutlineInputBorder _fieldBorder(Color color, {double width = 1}) => OutlineInputBorder(
  borderRadius: BorderRadius.circular(kRadiusControl),
  borderSide: BorderSide(color: color, width: width),
);

/// How much air a line needs. Thai stacks marks above and below the letters, and Burmese is taller
/// still.
typedef _Leading = ({double body, double small, double title, double section, double display});

extension ThemeEx on BuildContext {
  _Leading get _leading => switch (languageCode) {
    'th' => (body: 1.7, small: 1.65, title: 1.55, section: 1.5, display: 1.4),
    'my' => (body: 1.85, small: 1.8, title: 1.7, section: 1.7, display: 1.7),
    'ja' || 'zh' => (body: 1.7, small: 1.6, title: 1.4, section: 1.4, display: 1.35),
    _ => (body: 1.5, small: 1.45, title: 1.3, section: 1.25, display: 1.15),
  };

  /// Words are longer in Burmese and Japanese, so their headings are a little smaller.
  double get _headingScale => switch (languageCode) {
    'my' => 0.8,
    'ja' || 'zh' => 0.84,
    'th' => 0.92,
    _ => 1,
  };

  /// The heading of a page.
  TextStyle get displayText => TextStyle(
    fontFamily: _headingFont,
    fontWeight: medium,
    letterSpacing: 0,
    fontSize: clampDouble(21.6 + screenWidth * 0.017, 28, 42) * _headingScale,
    height: _leading.display,
    color: kNavy,
  );

  /// The heading of a part of a page.
  TextStyle get sectionText => TextStyle(
    fontFamily: _headingFont,
    fontWeight: medium,
    letterSpacing: 0,
    fontSize: clampDouble(19.2 + screenWidth * 0.007, 22, 28) * _headingScale,
    height: _leading.section,
    color: kNavy,
  );

  TextStyle get titleText => _body(tx20, _leading.title);
  TextStyle get priceText => _body(tx24, languageCode == 'my' ? 1.5 : 1.2, weight: semiBold);
  TextStyle get bodyText => _body(tx16, _leading.body);
  TextStyle get strongText => _body(tx16, _leading.body, weight: semiBold);
  TextStyle get smallText => _body(15, _leading.small);
  TextStyle get smallStrongText => _body(15, _leading.small, weight: semiBold);

  TextStyle _body(double size, double height, {FontWeight weight = FontWeight.w400}) => TextStyle(
    fontFamily: _bodyFont,
    fontWeight: weight,
    letterSpacing: 0,
    fontSize: size,
    height: height,
    color: kNavy,
  );
}

extension TextStyleX on TextStyle {
  TextStyle get muted => copyWith(color: kNavyMuted);
  TextStyle get onNavy => copyWith(color: kAlabaster);
  TextStyle get mutedOnNavy => copyWith(color: kAlabasterMuted);

  /// Digits of one width, so that prices line up and a count does not shake.
  TextStyle get tabular => copyWith(fontFeatures: const [FontFeature.tabularFigures()]);
}
