import '../models/building.dart';
import '../models/city.dart';
import '../models/place.dart';

abstract interface class PlaceRepository {
  /// Open cities, in display order.
  Future<List<City>> cities();

  Future<CityMap> cityMap(String cityId);

  /// Includes its station. Null if not found.
  Future<Building?> building(String id);
}
