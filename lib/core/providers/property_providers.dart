import 'dart:async';
import 'dart:math' as math;

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/models/building.dart';
import '../../domain/models/property.dart';
import '../../domain/models/property_filters.dart';
import 'api_providers.dart';

/// Availability goes stale quickly, so listings are only cached this long.
const Duration _cacheDuration = Duration(minutes: 5);

extension on Ref {
  /// Keeps the result long enough for back navigation to feel instant, then lets it expire.
  void keepWhileFresh() {
    final link = keepAlive();
    final timer = Timer(_cacheDuration, link.close);
    onDispose(timer.cancel);
  }
}

typedef SearchResults = ({List<Property> properties, bool hasMore, bool isLoadingMore});

/// Paginated results for one search.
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
      // Keep what's already loaded. The button is still there to retry.
      if (ref.mounted) state = AsyncData(current);
    }
  }
}

final searchResultsProvider = AsyncNotifierProvider.autoDispose
    .family<SearchResultsNotifier, SearchResults, PropertyFilters>(SearchResultsNotifier.new);

/// Matches per building. Keyed without the sort order, since it doesn't affect the counts.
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

  int? get lowestPrice =>
      isEmpty ? null : values.map((match) => match.lowestPrice).reduce(math.min);
}

final propertyProvider = FutureProvider.autoDispose.family<Property?, String>((ref, slug) {
  ref.keepWhileFresh();
  return ref.watch(propertyRepositoryProvider).findBySlug(slug);
});

/// All available homes in a building, top floor first.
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
