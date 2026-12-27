import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/providers/property_providers.dart';
import '../../core/utils/geo.dart';
import '../../domain/models/building.dart';
import '../../domain/models/named.dart';
import '../../domain/models/place.dart';
import '../../domain/models/property.dart';
import '../../domain/models/property_filters.dart';

const int _maxStations = 3;
const int _maxSimilar = 6;
const int _nearbyStops = 3;

typedef NearbyPlace = ({Named name, int metres});

/// Closest stations first, with distances rounded to 10 m.
List<NearbyPlace> nearestStations(CityMap map, GeoPoint position) {
  final stations = <NearbyPlace>[
    for (final station in map.stations.values)
      (name: station, metres: (metresBetween(position, station.position) / 10).round() * 10),
  ]..sort((a, b) => a.metres.compareTo(b.metres));
  return stations.take(_maxStations).toList();
}

/// Place ID for searching around a building: its station, or else its district.
String? placeAround(Building building) {
  final district = building.district;
  return building.stationId ?? (district == null ? null : Place.districtId(district.id));
}

/// Similar homes in other buildings nearby.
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

  // Distance in meters, plus penalties for a different price or bedroom count.
  double dissimilarity(Property other) =>
      metresBetween(building.position, other.building.position) +
      (other.price / property.price - 1).abs() * 4000 +
      (other.bedrooms - property.bedrooms).abs() * 1500;

  final candidates = [
    for (final other in results.properties)
      if (other.building.id != building.id) other,
  ]..sort((a, b) => dissimilarity(a).compareTo(dissimilarity(b)));
  return candidates.take(_maxSimilar).toList();
});
