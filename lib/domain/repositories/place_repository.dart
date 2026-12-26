import '../models/building.dart';
import '../models/city.dart';
import '../models/place.dart';

abstract interface class PlaceRepository {
  /// The open cities, in the order the team chose.
  Future<List<City>> cities();

  Future<CityMap> cityMap(String cityId);

  /// With its station. Null when there is no such building.
  Future<Building?> building(String id);
}
