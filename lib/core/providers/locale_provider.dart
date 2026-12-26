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

/// Each in its own words, for someone who cannot read the page they are on.
const Map<String, String> kLanguageNames = {
  'en': 'English',
  'th': 'ไทย',
  'zh': '中文',
  'ja': '日本語',
  'my': 'မြန်မာ',
};

class LocaleNotifier extends Notifier<Locale> {
  static const String _key = 'language';

  @override
  Locale build() {
    final chosen = ref.read(storageProvider).getString(_key);
    return kSupportedLocales.firstWhere(
      (locale) => locale.languageCode == chosen,
      orElse: () => kSupportedLocales.first,
    );
  }

  void setLocale(Locale locale) {
    state = locale;
    ref.read(storageProvider).setString(_key, locale.languageCode);
  }
}

final localeProvider = NotifierProvider<LocaleNotifier, Locale>(LocaleNotifier.new);
