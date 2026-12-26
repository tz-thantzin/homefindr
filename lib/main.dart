import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_web_plugins/url_strategy.dart';
import 'package:maplibre_gl/maplibre_gl.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'core/config/brand.dart';
import 'core/extensions/theme_ex.dart';
import 'core/providers/locale_provider.dart';
import 'core/providers/storage_provider.dart';
import 'core/router/app_router.dart';
import 'domain/models/session.dart';
import 'firebase_options.dart';
import 'l10n/app_localizations.dart';
import 'presentation/widgets/common/font_refresh.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  usePathUrlStrategy();
  // Served with the app, so that no other host gets to run code on a page with a session.
  MapLibreMap.webLibrarySource = const MapLibreJsSource.urls(
    scriptUrl: '/maplibre/maplibre-gl.mjs',
    styleUrl: '/maplibre/maplibre-gl.css',
  );
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  final storage = await SharedPreferences.getInstance();
  runApp(
    ProviderScope(
      retry: _retryOnce,
      overrides: [storageProvider.overrideWithValue(storage)],
      child: const HomezApp(),
    ),
  );
}

/// A second try gets past a dropped connection. After that a button on the page takes over.
Duration? _retryOnce(int retryCount, Object error) =>
    retryCount == 0 && error is! SignedOut ? const Duration(milliseconds: 500) : null;

class HomezApp extends ConsumerWidget {
  const HomezApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Rebuilds MaterialApp whenever the locale changes
    final locale = ref.watch(localeProvider);

    return MaterialApp.router(
      title: kBrandName,
      debugShowCheckedModeBanner: false,
      theme: buildTheme(),
      locale: locale,
      supportedLocales: kSupportedLocales,
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      routerConfig: AppRouter.router,
      builder: (context, page) => FontRefresh(child: page!),
    );
  }
}
