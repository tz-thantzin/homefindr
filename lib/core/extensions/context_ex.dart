import 'package:flutter/material.dart';

import '../../domain/models/city.dart';
import '../../domain/models/named.dart';
import '../../l10n/app_localizations.dart';
import '../constants/constant_sizes.dart';

extension ContextX on BuildContext {
  double get screenWidth => MediaQuery.sizeOf(this).width;
  double get screenHeight => MediaQuery.sizeOf(this).height;

  /// mobile < 780
  bool get isMobile => screenWidth < 780;

  /// tablet >= 780 and < 1100
  bool get isTablet => screenWidth >= 780 && screenWidth < 1100;

  /// desktop >= 1100
  bool get isDesktop => screenWidth >= 1100;

  /// One of three values, by the width of the screen.
  T responsive<T>({required T mobile, T? tablet, required T desktop}) {
    if (isMobile) return mobile;
    return isDesktop ? desktop : tablet ?? desktop;
  }

  /// The space beside the one centred column that every page uses. It is padding, so a background
  /// or a scrolling row can still reach the edge of the screen.
  double get gutter {
    final least = isMobile ? s16 : s32;
    final beside = (screenWidth - kMaxContentWidth) / 2;
    return beside > least ? beside : least;
  }

  bool get prefersReducedMotion => MediaQuery.disableAnimationsOf(this);

  AppLocalizations get localization => AppLocalizations.of(this)!;
  String get languageCode => Localizations.localeOf(this).languageCode;

  String nameOf(Named named) => named.nameIn(languageCode);
  String cityName(City city) => city.nameIn(languageCode);

  double percentWidth(double percent) => screenWidth * (percent / 100);
  double percentHeight(double percent) => screenHeight * (percent / 100);
}
