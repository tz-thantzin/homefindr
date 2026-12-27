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
  // Self-hosted. Third-party scripts shouldn't run on pages that hold a session.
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
      child: const NextKeyApp(),
    ),
  );
}

/// One automatic retry for dropped connections. After that the user gets a retry button.
Duration? _retryOnce(int retryCount, Object error) =>
    retryCount == 0 && error is! SignedOut ? const Duration(milliseconds: 500) : null;

class NextKeyApp extends ConsumerWidget {
  const NextKeyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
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
