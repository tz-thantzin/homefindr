import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../domain/models/city.dart';
import '../../domain/models/named.dart';
import '../../l10n/app_localizations.dart';
import '../constants/constant_sizes.dart';

extension ContextX on BuildContext {
  static const double _tabletMinWidth = 780;
  static const double _desktopMinWidth = 1100;

  double get screenWidth => MediaQuery.sizeOf(this).width;
  double get screenHeight => MediaQuery.sizeOf(this).height;

  bool get isMobile => screenWidth < _tabletMinWidth;
  bool get isTablet => !isMobile && !isDesktop;
  bool get isDesktop => screenWidth >= _desktopMinWidth;

  /// Picks a value for the current breakpoint. Tablet falls back to desktop.
  T responsive<T>({required T mobile, T? tablet, required T desktop}) {
    if (isMobile) return mobile;
    return isDesktop ? desktop : tablet ?? desktop;
  }

  /// Horizontal inset that centers page content. Applied as padding rather than a max width, so
  /// backgrounds and horizontal scrollers can still run edge to edge.
  double get gutter => math.max(isMobile ? s16 : s32, (screenWidth - kMaxContentWidth) / 2);

  bool get prefersReducedMotion => MediaQuery.disableAnimationsOf(this);

  AppLocalizations get localization => AppLocalizations.of(this)!;
  String get languageCode => Localizations.localeOf(this).languageCode;

  String nameOf(Named named) => named.nameIn(languageCode);
  String cityName(City city) => city.nameIn(languageCode);

  double percentWidth(double percent) => screenWidth * (percent / 100);
  double percentHeight(double percent) => screenHeight * (percent / 100);
}
