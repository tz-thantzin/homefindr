import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/providers/place_providers.dart';
import '../../core/providers/property_providers.dart';
import '../../domain/models/building.dart';
import '../../domain/models/place.dart';
import '../../domain/models/property.dart';
import '../../domain/models/property_filters.dart';

/// What a visitor looks for on the front page. All of its parts follow the chosen deal.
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

const int _mostFeatured = 6;
const int _mostLatest = 8;
const int _mostPopular = 8;
const int _mostBuildings = 6;

/// The homes that the front page shows by photo.
final frontPropertiesProvider = FutureProvider.autoDispose.family<FrontProperties, CityDeal>((
  ref,
  key,
) async {
  final filters = PropertyFilters(cityId: key.cityId, deal: key.deal);
  final (results, chosen) = await (
    ref.watch(searchResultsProvider(filters).future),
    ref.watch(featuredPropertiesProvider(key.cityId).future),
  ).wait;

  final front = chosen.where((property) => property.deal == key.deal).toList();
  final frontIds = {for (final property in front) property.id};
  final newest = results.properties.where((property) => !frontIds.contains(property.id)).toList();

  // One home for each main photo, so that every press of the key opens something new.
  final byPhoto = <String, Property>{};
  for (final property in [...front, ...newest]) {
    final photo = property.photos.firstOrNull;
    if (photo != null) byPhoto.putIfAbsent(photo.path, () => property);
  }
  final featured = byPhoto.values.take(_mostFeatured).toList();

  // Those at the top of the page come last, so a city with a handful of homes still lists them all.
  final latest = [
    ...front,
    ...newest.where((property) => !featured.contains(property)),
    ...newest.where(featured.contains),
  ].where((property) => property.photos.isNotEmpty);
  return (featured: featured, latest: latest.take(_mostLatest).toList());
});

/// How many homes there are at each station.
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

/// Every district with homes, the busiest first, each with the photo of a home in it.
final districtTilesProvider = FutureProvider.autoDispose.family<List<DistrictTile>, CityDeal>((
  ref,
  key,
) async {
  final ((map, matches), covers) = await (
    _mapAndMatches(ref, key),
    ref.watch(coversProvider(key.cityId).future),
  ).wait;

  final tiles = <DistrictTile>[];
  final photosOf = <String, List<PropertyPhoto>>{};
  for (final district in map.districts) {
    final inside = map.buildings.where((building) => building.district == district);
    final found = {for (final building in inside) building.id: ?matches[building.id]};
    if (found.isEmpty) continue;
    photosOf[district.id] = [for (final building in inside) ...?covers[building.id]];
    tiles.add((
      district: district,
      homes: found.totalHomes,
      lowestPrice: found.lowestPrice!,
      photo: null,
    ));
  }
  tiles.sort((one, other) => other.homes.compareTo(one.homes));

  // The same room twice in a row looks like a mistake.
  final used = <String>{};
  return [
    for (final tile in tiles)
      () {
        final own = photosOf[tile.district.id]!;
        final photo = own.where((photo) => !used.contains(photo.path)).firstOrNull;
        if (photo != null) used.add(photo.path);
        return (
          district: tile.district,
          homes: tile.homes,
          lowestPrice: tile.lowestPrice,
          photo: photo ?? own.firstOrNull,
        );
      }(),
  ];
});

/// The stations with the most homes, or the districts of a city without trains.
final popularPlacesProvider = FutureProvider.autoDispose.family<List<Place>, CityDeal>((
  ref,
  key,
) async {
  final map = await ref.watch(cityMapProvider(key.cityId).future);
  if (!map.hasTrains) {
    final tiles = await ref.watch(districtTilesProvider(key).future);
    return [for (final tile in tiles.take(_mostPopular)) Place.district(tile.district)];
  }
  final homes = await ref.watch(homesByStationProvider(key).future);
  final busiest = homes.entries.toList()..sort((one, other) => other.value.compareTo(one.value));
  return [for (final MapEntry(key: id) in busiest.take(_mostPopular)) ?map.placeOf(id)];
});

typedef BusyBuilding = ({Building building, int homes, int? lowestRent});

/// The buildings with the most homes, to rent and for sale together.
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
  ]..sort((one, other) => other.homes.compareTo(one.homes));
  return buildings.take(_mostBuildings).toList();
});

Future<(CityMap, Map<String, BuildingMatch>)> _mapAndMatches(Ref ref, CityDeal key) {
  final filters = PropertyFilters(cityId: key.cityId, deal: key.deal);
  return (
    ref.watch(cityMapProvider(key.cityId).future),
    ref.watch(buildingMatchesProvider(filters).future),
  ).wait;
}
