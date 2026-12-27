import '../models/building.dart';
import '../models/property.dart';
import '../models/property_filters.dart';

/// One page of search results.
typedef PropertyPage = ({List<Property> properties, bool hasMore});

/// Main photo of a home and the building it's in.
typedef Cover = ({String buildingId, PropertyPhoto photo});

abstract interface class PropertyRepository {
  /// Pass the last loaded home as [after] to get the next page.
  Future<PropertyPage> search(PropertyFilters filters, {Property? after});

  /// Matches per building. Their sum is the total result count.
  Future<List<BuildingMatch>> countByBuilding(PropertyFilters filters);

  /// Homes picked by the team, most recent pick first.
  Future<List<Property>> featured(String cityId);

  /// Also returns rented and sold homes, so old links keep working.
  Future<Property?> findBySlug(String slug);

  Future<List<Property>> findBySlugs(Iterable<String> slugs);

  /// Available homes in a building, for rent and for sale.
  Future<List<Property>> inBuilding(String buildingId);

  /// Photos of available homes, most recently confirmed first.
  Future<List<Cover>> covers(String cityId);
}
