import 'package:flutter/material.dart';

/// Measures all text again when a font arrives.
///
/// The browser fetches the letters of Burmese, Chinese and Japanese only once they are on the page.
/// Flutter then redraws the text, but an [IntrinsicWidth] or [IntrinsicHeight] around it keeps the
/// size it had without those letters. Text gives that size up when its scaler changes, so every new
/// font comes with a new scaler that scales as before.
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

/// Scales like [base], and is only equal to a scaler of the same [arrival].
@immutable
class _FreshScaler extends TextScaler {
  const _FreshScaler(this.base, this.arrival);

  final TextScaler base;
  final int arrival;

  @override
  double scale(double fontSize) => base.scale(fontSize);

  /// Only here to be different: [MediaQueryData] compares this number and not the scaler, and would
  /// not tell the text below it. Sizes come from [scale].
  @override
  // ignore: deprecated_member_use
  double get textScaleFactor => base.textScaleFactor + arrival * 1e-6;

  @override
  bool operator ==(Object other) =>
      other is _FreshScaler && other.base == base && other.arrival == arrival;

  @override
  int get hashCode => Object.hash(base, arrival);
}
