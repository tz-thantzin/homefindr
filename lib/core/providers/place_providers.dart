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

// Places and settings rarely change, so these are fetched once and kept for the session.

final citiesProvider = FutureProvider<List<City>>(
  (ref) => ref.watch(placeRepositoryProvider).cities(),
);

/// Falls back to the first city if the ID is unknown or the city is closed.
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

/// Footer pages, titles only. Use [sitePageProvider] for the body.
final sitePagesProvider = FutureProvider<List<SitePage>>(
  (ref) => ref.watch(siteRepositoryProvider).pages(),
);

final sitePageProvider = FutureProvider.autoDispose.family<SitePage?, String>(
  (ref, id) => ref.watch(siteRepositoryProvider).page(id),
);

final projectsProvider = FutureProvider<List<Project>>(
  (ref) => ref.watch(projectRepositoryProvider).all(),
);

/// Base map style. Null on failure, and the train lines still draw without it.
final streetsProvider = FutureProvider<Json?>((ref) async {
  final client = ref.watch(httpClientProvider);
  try {
    final response = await client.get(Uri.parse(AppConfig.streetsUrl));
    return response.statusCode == 200 ? jsonDecode(response.body) as Json : null;
  } on Exception {
    return null;
  }
});

/// Last city the user looked at. Used by pages that aren't tied to one.
class LastCityNotifier extends Notifier<String> {
  @override
  String build() => City.firstId;

  void remember(String cityId) => state = cityId;
}

final lastCityProvider = NotifierProvider<LastCityNotifier, String>(LastCityNotifier.new);
