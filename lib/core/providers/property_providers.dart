import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/models/building.dart';
import '../../domain/models/property.dart';
import '../../domain/models/property_filters.dart';
import 'api_providers.dart';

/// Availability is the promise of the site, so an answer about homes only lives this long.
const Duration _freshFor = Duration(minutes: 5);

extension on Ref {
  /// Going back to a page is instant, while a later visit asks again.
  void keepWhileFresh() {
    final link = keepAlive();
    final timer = Timer(_freshFor, link.close);
    onDispose(timer.cancel);
  }
}

typedef SearchResults = ({List<Property> properties, bool hasMore, bool isLoadingMore});

/// The homes of one search, page after page.
class SearchResultsNotifier extends AsyncNotifier<SearchResults> {
  SearchResultsNotifier(this.filters);

  final PropertyFilters filters;

  @override
  Future<SearchResults> build() async {
    ref.keepWhileFresh();
    final page = await ref.watch(propertyRepositoryProvider).search(filters);
    return (properties: page.properties, hasMore: page.hasMore, isLoadingMore: false);
  }

  Future<void> loadMore() async {
    final current = state.value;
    if (current == null || !current.hasMore || current.isLoadingMore) return;

    state = AsyncData((
      properties: current.properties,
      hasMore: current.hasMore,
      isLoadingMore: true,
    ));
    try {
      final page = await ref
          .read(propertyRepositoryProvider)
          .search(filters, after: current.properties.last);
      if (!ref.mounted) return;
      state = AsyncData((
        properties: [...current.properties, ...page.properties],
        hasMore: page.hasMore,
        isLoadingMore: false,
      ));
    } on Exception {
      // The homes already on the page stay, and the button is there for another try.
      if (ref.mounted) state = AsyncData(current);
    }
  }
}

final searchResultsProvider = AsyncNotifierProvider.autoDispose
    .family<SearchResultsNotifier, SearchResults, PropertyFilters>(SearchResultsNotifier.new);

/// The matches of a search by building. How it is sorted makes no difference to them.
final _matchesProvider = FutureProvider.autoDispose
    .family<Map<String, BuildingMatch>, PropertyFilters>((ref, filters) async {
      ref.keepWhileFresh();
      final matches = await ref.watch(propertyRepositoryProvider).countByBuilding(filters);
      return {for (final match in matches) match.buildingId: match};
    });

FutureProvider<Map<String, BuildingMatch>> buildingMatchesProvider(PropertyFilters filters) =>
    _matchesProvider(filters.copyWith(sort: PropertySort.confirmed));

extension BuildingMatchesX on Map<String, BuildingMatch> {
  int get totalHomes => values.fold(0, (total, match) => total + match.homes);

  int? get lowestPrice => values.fold(null, (lowest, match) {
    return lowest == null || match.lowestPrice < lowest ? match.lowestPrice : lowest;
  });
}

final propertyProvider = FutureProvider.autoDispose.family<Property?, String>((ref, slug) {
  ref.keepWhileFresh();
  return ref.watch(propertyRepositoryProvider).findBySlug(slug);
});

/// Every available home in a building, from the top floor down.
final buildingHomesProvider = FutureProvider.autoDispose.family<List<Property>, String>((
  ref,
  buildingId,
) {
  ref.keepWhileFresh();
  return ref.watch(propertyRepositoryProvider).inBuilding(buildingId);
});

final featuredPropertiesProvider = FutureProvider.autoDispose.family<List<Property>, String>((
  ref,
  cityId,
) {
  ref.keepWhileFresh();
  return ref.watch(propertyRepositoryProvider).featured(cityId);
});

final coversProvider = FutureProvider.autoDispose.family<Map<String, List<PropertyPhoto>>, String>((
  ref,
  cityId,
) async {
  ref.keepWhileFresh();
  final covers = await ref.watch(propertyRepositoryProvider).covers(cityId);
  final byBuilding = <String, List<PropertyPhoto>>{};
  for (final (:buildingId, :photo) in covers) {
    byBuilding.putIfAbsent(buildingId, () => []).add(photo);
  }
  return byBuilding;
});
