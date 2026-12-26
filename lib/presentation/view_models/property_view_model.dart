import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/providers/property_providers.dart';
import '../../core/utils/geo.dart';
import '../../domain/models/building.dart';
import '../../domain/models/named.dart';
import '../../domain/models/place.dart';
import '../../domain/models/property.dart';
import '../../domain/models/property_filters.dart';

const int _mostStations = 3;
const int _mostSimilar = 6;
const int _nearbyStops = 3;

typedef NearbyPlace = ({Named name, int metres});

/// The stations around a point, the nearest first, to the nearest ten metres.
List<NearbyPlace> nearestStations(CityMap map, GeoPoint position) {
  final stations = <NearbyPlace>[
    for (final station in map.stations.values)
      (name: station, metres: (metresBetween(position, station.position) / 10).round() * 10),
  ]..sort((one, other) => one.metres.compareTo(other.metres));
  return stations.take(_mostStations).toList();
}

/// The id to search near a building: its station, or its district where there is none.
String? placeAround(Building building) {
  final district = building.district;
  return building.stationId ?? (district == null ? null : Place.districtId(district.id));
}

/// Homes like this one in other buildings a few stops away.
final similarPropertiesProvider = FutureProvider.autoDispose.family<List<Property>, String>((
  ref,
  slug,
) async {
  final property = await ref.watch(propertyProvider(slug).future);
  if (property == null) return const [];

  final building = property.building;
  final results = await ref.watch(
    searchResultsProvider(
      PropertyFilters(
        cityId: building.cityId,
        deal: property.deal,
        near: placeAround(building),
        stops: building.stationId == null ? 0 : _nearbyStops,
      ),
    ).future,
  );

  // A different price or one more bedroom weighs as much as this many metres.
  double unlikeness(Property other) =>
      metresBetween(building.position, other.building.position) +
      (other.price / property.price - 1).abs() * 4000 +
      (other.bedrooms - property.bedrooms).abs() * 1500;

  final others = [
    for (final other in results.properties)
      if (other.building.id != building.id) other,
  ]..sort((one, other) => unlikeness(one).compareTo(unlikeness(other)));
  return others.take(_mostSimilar).toList();
});
