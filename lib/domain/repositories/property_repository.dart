import '../models/building.dart';
import '../models/property.dart';
import '../models/property_filters.dart';

/// The homes of one page of a search, and whether more follow.
typedef PropertyPage = ({List<Property> properties, bool hasMore});

/// The main photo of a home, by the building it is in.
typedef Cover = ({String buildingId, PropertyPhoto photo});

abstract interface class PropertyRepository {
  /// The homes after [after], or the first ones.
  Future<PropertyPage> search(PropertyFilters filters, {Property? after});

  /// How many homes match in each building. The sum is the size of the whole search.
  Future<List<BuildingMatch>> countByBuilding(PropertyFilters filters);

  /// The homes the team shows first, the latest choice first.
  Future<List<Property>> featured(String cityId);

  /// Rented and sold homes keep their page, so an old link still explains itself.
  Future<Property?> findBySlug(String slug);

  Future<List<Property>> findBySlugs(Iterable<String> slugs);

  /// Every available home in a building, to rent and for sale.
  Future<List<Property>> inBuilding(String buildingId);

  /// Photos of available homes, the last confirmed first.
  Future<List<Cover>> covers(String cityId);
}
