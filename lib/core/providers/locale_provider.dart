import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'storage_provider.dart';

const List<Locale> kSupportedLocales = [
  Locale('en'),
  Locale('th'),
  Locale('zh'),
  Locale('ja'),
  Locale('my'),
];

/// Each language in its own script, so people can find theirs from any locale.
const Map<String, String> kLanguageNames = {
  'en': 'English',
  'th': 'ไทย',
  'zh': '中文',
  'ja': '日本語',
  'my': 'မြန်မာ',
};

class LocaleNotifier extends Notifier<Locale> {
  static const String _storageKey = 'language';

  @override
  Locale build() {
    final languageCode = ref.read(storageProvider).getString(_storageKey);
    return kSupportedLocales.firstWhere(
      (locale) => locale.languageCode == languageCode,
      orElse: () => kSupportedLocales.first,
    );
  }

  void setLocale(Locale locale) {
    state = locale;
    unawaited(ref.read(storageProvider).setString(_storageKey, locale.languageCode));
  }
}

final localeProvider = NotifierProvider<LocaleNotifier, Locale>(LocaleNotifier.new);
