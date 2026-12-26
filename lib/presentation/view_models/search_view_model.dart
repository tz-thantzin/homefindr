import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/providers/place_providers.dart';
import '../../core/providers/property_providers.dart';
import '../../domain/models/building.dart';
import '../../domain/models/place.dart';
import '../../domain/models/property_filters.dart';

/// The filters an address asks for, less what its city does not know.
final knownFiltersProvider = FutureProvider.autoDispose.family<PropertyFilters, PropertyFilters>((
  ref,
  asked,
) async {
  final (city, askedMap) = await (
    ref.watch(cityProvider(asked.cityId).future),
    ref.watch(cityMapProvider(asked.cityId).future),
  ).wait;
  // An unknown city becomes the first one, which has another map.
  final map = city.id == asked.cityId ? askedMap : await ref.watch(cityMapProvider(city.id).future);
  final place = map.placeOf(asked.near);
  return asked.copyWith(
    cityId: city.id,
    near: place?.id,
    stops: place?.kind == PlaceKind.station ? asked.stops : 0,
  );
});

typedef WayOut = ({int? lowestPrice, int? budget, int? stops});

/// How many stops further a search may look, the shortest ride first.
const List<int> _widerBy = [1, 2, 4];

/// When nothing matches: the smallest change to the budget, or to the ride, that shows a home.
final wayOutProvider = FutureProvider.autoDispose.family<WayOut, PropertyFilters>((
  ref,
  filters,
) async {
  final (city, map) = await (
    ref.watch(cityProvider(filters.cityId).future),
    ref.watch(cityMapProvider(filters.cityId).future),
  ).wait;
  final isStation = map.placeOf(filters.near)?.kind == PlaceKind.station;
  final widerStops = [
    if (isStation)
      for (final more in _widerBy)
        if (filters.stops + more <= PropertyFilters.mostStops) filters.stops + more,
  ];
  final (atAnyPrice, wider) = await (
    filters.maxPrice == null
        ? Future.value(const <String, BuildingMatch>{})
        : ref.watch(buildingMatchesProvider(filters.copyWith(maxPrice: null)).future),
    Future.wait([
      for (final stops in widerStops)
        ref.watch(buildingMatchesProvider(filters.copyWith(stops: stops)).future),
    ]),
  ).wait;

  final lowest = atAnyPrice.lowestPrice;
  final budgets = PropertyFilters.budgets(filters.deal, city.currency);
  return (
    lowestPrice: lowest,
    budget: lowest == null ? null : budgets.where((budget) => budget >= lowest).firstOrNull,
    stops: [
      for (final (index, matches) in wider.indexed)
        if (matches.isNotEmpty) widerStops[index],
    ].firstOrNull,
  );
});
