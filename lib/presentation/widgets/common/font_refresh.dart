import 'package:flutter/material.dart';

/// Forces a text relayout whenever a font finishes loading.
///
/// On the web, Burmese, Chinese and Japanese fonts are only fetched once their glyphs are on
/// screen. Flutter repaints the text, but an [IntrinsicWidth] or [IntrinsicHeight] above it keeps
/// the size it measured with the fallback font. Changing the text scaler invalidates that cache, so
/// we hand out a new, equivalent scaler every time a font arrives.
class FontRefresh extends StatefulWidget {
  const FontRefresh({super.key, required this.child});

  final Widget child;

  @override
  State<FontRefresh> createState() => _FontRefreshState();
}

class _FontRefreshState extends State<FontRefresh> {
  int _arrivals = 0;

  @override
  void initState() {
    super.initState();
    PaintingBinding.instance.systemFonts.addListener(_onFontArrived);
  }

  @override
  void dispose() {
    PaintingBinding.instance.systemFonts.removeListener(_onFontArrived);
    super.dispose();
  }

  void _onFontArrived() => setState(() => _arrivals++);

  @override
  Widget build(BuildContext context) => MediaQuery(
    data: MediaQuery.of(
      context,
    ).copyWith(textScaler: _FreshScaler(MediaQuery.textScalerOf(context), _arrivals)),
    child: widget.child,
  );
}

/// Behaves like [base], but only equals scalers from the same [arrival].
@immutable
class _FreshScaler extends TextScaler {
  const _FreshScaler(this.base, this.arrival);

  final TextScaler base;
  final int arrival;

  @override
  double scale(double fontSize) => base.scale(fontSize);

  /// [MediaQueryData] compares this value rather than the scaler, so it has to differ slightly or
  /// descendants won't rebuild. Actual sizes come from [scale].
  @override
  // ignore: deprecated_member_use
  double get textScaleFactor => base.textScaleFactor + arrival * 1e-6;

  @override
  bool operator ==(Object other) =>
      other is _FreshScaler && other.base == base && other.arrival == arrival;

  @override
  int get hashCode => Object.hash(base, arrival);
}
