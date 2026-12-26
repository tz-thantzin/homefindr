import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:homefindr/core/extensions/theme_ex.dart';
import 'package:homefindr/core/providers/api_providers.dart';
import 'package:homefindr/core/providers/locale_provider.dart';
import 'package:homefindr/core/providers/storage_provider.dart';
import 'package:homefindr/core/router/app_router.dart';
import 'package:homefindr/l10n/app_localizations.dart';
import 'package:homefindr/presentation/widgets/common/font_refresh.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'fake_api.dart';
import 'fake_streets.dart';

/// A phone, a tablet and a computer.
const Map<String, Size> screens = {
  'phone': Size(390, 844),
  'tablet': Size(820, 1100),
  'desktop': Size(1440, 900),
};

/// The font of the test framework is much wider than ours, and would overflow for no reason.
Future<void> loadAppFonts() async {
  for (final (family, files) in [
    ('Anuphan', ['Anuphan-Regular', 'Anuphan-SemiBold']),
    ('Fahkwang', ['Fahkwang-Medium']),
  ]) {
    final loader = FontLoader(family);
    for (final file in files) {
      loader.addFont(
        File('assets/fonts/$file.ttf').readAsBytes().then((bytes) => ByteData.sublistView(bytes)),
      );
    }
    await loader.load();
  }
}

String addressOf(GoRouter router) => router.routerDelegate.currentConfiguration.uri.toString();

/// Opens the app at [location] and waits for the answers of [api].
Future<GoRouter> pumpApp(
  WidgetTester tester, {
  required FakeApi api,
  required Size size,
  String location = '/',
  Locale locale = const Locale('en'),
  bool isSignedIn = false,
}) async {
  FakeStreets.install();
  // Photos look for a place to be kept in. Without an answer they stay their own colour.
  tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
    const MethodChannel('plugins.flutter.io/path_provider'),
    (_) => Completer<Object?>().future,
  );
  tester.view
    ..physicalSize = size
    ..devicePixelRatio = 1;
  addTearDown(tester.view.reset);

  SharedPreferences.setMockInitialValues({
    'language': locale.languageCode,
    if (isSignedIn) 'session': jsonEncode(sessionJson()),
  });
  final storage = await SharedPreferences.getInstance();
  final router = AppRouter.create(initialLocation: location);
  addTearDown(router.dispose);
  await tester.pumpWidget(
    ProviderScope(
      retry: (_, _) => null,
      overrides: [
        httpClientProvider.overrideWithValue(api.client),
        storageProvider.overrideWithValue(storage),
      ],
      child: Consumer(
        builder: (context, ref, _) => MaterialApp.router(
          theme: buildTheme(),
          locale: ref.watch(localeProvider),
          supportedLocales: kSupportedLocales,
          localizationsDelegates: const [
            AppLocalizations.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          routerConfig: router,
          builder: (context, page) => FontRefresh(child: page!),
        ),
      ),
    ),
  );
  await tester.pumpAndSettle();
  return router;
}
