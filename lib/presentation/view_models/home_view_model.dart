import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/providers/place_providers.dart';
import '../../core/providers/property_providers.dart';
import '../../domain/models/building.dart';
import '../../domain/models/place.dart';
import '../../domain/models/property.dart';
import '../../domain/models/property_filters.dart';

/// State of the home page search form. The other sections follow its deal.
class HomeSearchNotifier extends Notifier<PropertyFilters> {
  HomeSearchNotifier(this.cityId);

  final String cityId;

  @override
  PropertyFilters build() => PropertyFilters(cityId: cityId);

  void change(PropertyFilters filters) => state = filters;
}

final homeSearchProvider = NotifierProvider.autoDispose
    .family<HomeSearchNotifier, PropertyFilters, String>(HomeSearchNotifier.new);

typedef CityDeal = ({String cityId, Deal deal});

typedef FrontProperties = ({List<Property> featured, List<Property> latest});

const int _maxFeatured = 6;
const int _maxLatest = 8;
const int _maxPopular = 8;
const int _maxBuildings = 6;

/// Homes for the hero and the "latest" section.
final frontPropertiesProvider = FutureProvider.autoDispose.family<FrontProperties, CityDeal>((
  ref,
  key,
) async {
  final filters = PropertyFilters(cityId: key.cityId, deal: key.deal);
  final (results, featuredByTeam) = await (
    ref.watch(searchResultsProvider(filters).future),
    ref.watch(featuredPropertiesProvider(key.cityId).future),
  ).wait;

  final teamPicks = featuredByTeam.where((property) => property.deal == key.deal).toList();
  final teamPickIds = {for (final property in teamPicks) property.id};
  final newest = results.properties
      .where((property) => !teamPickIds.contains(property.id))
      .toList();

  // One home per main photo, so the hero never shows the same picture twice.
  final byPhoto = <String, Property>{};
  for (final property in [...teamPicks, ...newest]) {
    final photo = property.photos.firstOrNull;
    if (photo != null) byPhoto.putIfAbsent(photo.path, () => property);
  }
  final featured = byPhoto.values.take(_maxFeatured).toList();

  // Homes already in the hero go last. Small cities would otherwise have an empty section.
  final latest = [
    ...teamPicks,
    ...newest.where((property) => !featured.contains(property)),
    ...newest.where(featured.contains),
  ].where((property) => property.photos.isNotEmpty);
  return (featured: featured, latest: latest.take(_maxLatest).toList());
});

/// Number of homes per station.
final homesByStationProvider = FutureProvider.autoDispose.family<Map<String, int>, CityDeal>((
  ref,
  key,
) async {
  final (map, matches) = await _mapAndMatches(ref, key);
  final homes = <String, int>{};
  for (final building in map.buildings) {
    final (id, match) = (building.stationId, matches[building.id]);
    if (id != null && match != null) homes[id] = (homes[id] ?? 0) + match.homes;
  }
  return homes;
});

typedef DistrictTile = ({Area district, int homes, int lowestPrice, PropertyPhoto? photo});

/// Districts that have homes, busiest first.
final districtTilesProvider = FutureProvider.autoDispose.family<List<DistrictTile>, CityDeal>((
  ref,
  key,
) async {
  final ((map, matches), covers) = await (
    _mapAndMatches(ref, key),
    ref.watch(coversProvider(key.cityId).future),
  ).wait;

  final tiles = <DistrictTile>[];
  final photosByDistrict = <String, List<PropertyPhoto>>{};
  for (final district in map.districts) {
    final buildings = map.buildings.where((building) => building.district == district);
    final districtMatches = {for (final building in buildings) building.id: ?matches[building.id]};
    if (districtMatches.isEmpty) continue;
    photosByDistrict[district.id] = [for (final building in buildings) ...?covers[building.id]];
    tiles.add((
      district: district,
      homes: districtMatches.totalHomes,
      lowestPrice: districtMatches.lowestPrice!,
      photo: null,
    ));
  }
  tiles.sort((a, b) => b.homes.compareTo(a.homes));

  // Prefer a photo that no other tile is using.
  final usedPaths = <String>{};
  PropertyPhoto? pickPhoto(Area district) {
    final photos = photosByDistrict[district.id]!;
    for (final photo in photos) {
      if (usedPaths.add(photo.path)) return photo;
    }
    return photos.firstOrNull;
  }

  return [
    for (final (:district, :homes, :lowestPrice, photo: _) in tiles)
      (district: district, homes: homes, lowestPrice: lowestPrice, photo: pickPhoto(district)),
  ];
});

/// Busiest stations, or districts in cities without trains.
final popularPlacesProvider = FutureProvider.autoDispose.family<List<Place>, CityDeal>((
  ref,
  key,
) async {
  final map = await ref.watch(cityMapProvider(key.cityId).future);
  if (!map.hasTrains) {
    final tiles = await ref.watch(districtTilesProvider(key).future);
    return [for (final tile in tiles.take(_maxPopular)) Place.district(tile.district)];
  }
  final homes = await ref.watch(homesByStationProvider(key).future);
  final busiest = homes.entries.toList()..sort((a, b) => b.value.compareTo(a.value));
  return [for (final MapEntry(key: id) in busiest.take(_maxPopular)) ?map.placeOf(id)];
});

typedef BusyBuilding = ({Building building, int homes, int? lowestRent});

/// Buildings with the most homes across rent and sale.
final busiestBuildingsProvider = FutureProvider.autoDispose.family<List<BusyBuilding>, String>((
  ref,
  cityId,
) async {
  final ((map, rent), (_, sale)) = await (
    _mapAndMatches(ref, (cityId: cityId, deal: Deal.rent)),
    _mapAndMatches(ref, (cityId: cityId, deal: Deal.sale)),
  ).wait;
  final buildings = <BusyBuilding>[
    for (final building in map.buildings)
      if ((rent[building.id]?.homes ?? 0) + (sale[building.id]?.homes ?? 0) case final homes
          when homes > 0)
        (
          building: building.copyWith(station: map.stations[building.stationId]),
          homes: homes,
          lowestRent: rent[building.id]?.lowestPrice,
        ),
  ]..sort((a, b) => b.homes.compareTo(a.homes));
  return buildings.take(_maxBuildings).toList();
});

Future<(CityMap, Map<String, BuildingMatch>)> _mapAndMatches(Ref ref, CityDeal key) {
  final filters = PropertyFilters(cityId: key.cityId, deal: key.deal);
  return (
    ref.watch(cityMapProvider(key.cityId).future),
    ref.watch(buildingMatchesProvider(filters).future),
  ).wait;
}
