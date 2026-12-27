import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/providers/place_providers.dart';
import '../../core/providers/property_providers.dart';
import '../../domain/models/building.dart';
import '../../domain/models/place.dart';
import '../../domain/models/property_filters.dart';

/// Filters from the URL, minus any place the city doesn't have.
final knownFiltersProvider = FutureProvider.autoDispose.family<PropertyFilters, PropertyFilters>((
  ref,
  asked,
) async {
  final (city, askedMap) = await (
    ref.watch(cityProvider(asked.cityId).future),
    ref.watch(cityMapProvider(asked.cityId).future),
  ).wait;
  // Unknown city IDs resolve to the default city, which has a different map.
  final map = city.id == asked.cityId ? askedMap : await ref.watch(cityMapProvider(city.id).future);
  final place = map.placeOf(asked.near);
  return asked.copyWith(
    cityId: city.id,
    near: place?.id,
    stops: place?.kind == PlaceKind.station ? asked.stops : 0,
  );
});

typedef WayOut = ({int? lowestPrice, int? budget, int? stops});

/// How many extra stops to try, in order.
const List<int> _extraStops = [1, 2, 4];

/// For empty results: the smallest budget or distance change that would return something.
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
      for (final more in _extraStops)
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
