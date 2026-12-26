import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/models/building.dart';
import '../../domain/models/city.dart';
import '../../domain/models/place.dart';
import '../../domain/models/project.dart';
import '../../domain/models/site_page.dart';
import '../../domain/models/site_settings.dart';
import '../config/app_config.dart';
import '../network/api_client.dart';
import 'api_providers.dart';

// Places and settings change a few times a week, so each is asked for once and kept.

final citiesProvider = FutureProvider<List<City>>(
  (ref) => ref.watch(placeRepositoryProvider).cities(),
);

/// An address can name any city. An unknown or closed one becomes the first.
final cityProvider = FutureProvider.family<City, String>((ref, id) async {
  final cities = await ref.watch(citiesProvider.future);
  return cities.firstWhere((city) => city.id == id, orElse: () => cities.first);
});

final cityMapProvider = FutureProvider.family<CityMap, String>(
  (ref, cityId) => ref.watch(placeRepositoryProvider).cityMap(cityId),
);

final buildingProvider = FutureProvider.family<Building?, String>(
  (ref, id) => ref.watch(placeRepositoryProvider).building(id),
);

final siteSettingsProvider = FutureProvider<SiteSettings>(
  (ref) => ref.watch(siteRepositoryProvider).settings(),
);

/// The pages that the foot of the site links to, without their text.
final sitePagesProvider = FutureProvider<List<SitePage>>(
  (ref) => ref.watch(siteRepositoryProvider).pages(),
);

final sitePageProvider = FutureProvider.autoDispose.family<SitePage?, String>(
  (ref, id) => ref.watch(siteRepositoryProvider).page(id),
);

final projectsProvider = FutureProvider<List<Project>>(
  (ref) => ref.watch(projectRepositoryProvider).all(),
);

/// How to draw the streets of the world. Without an answer the trains still have their map.
final streetsProvider = FutureProvider<Json?>((ref) async {
  final client = ref.watch(httpClientProvider);
  try {
    final response = await client.get(Uri.parse(AppConfig.streetsUrl));
    return response.statusCode == 200 ? jsonDecode(response.body) as Json : null;
  } on Exception {
    return null;
  }
});

/// The city a visitor last looked at, for the pages that name none.
class LastCityNotifier extends Notifier<String> {
  @override
  String build() => City.firstId;

  void remember(String cityId) => state = cityId;
}

final lastCityProvider = NotifierProvider<LastCityNotifier, String>(LastCityNotifier.new);
