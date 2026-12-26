import '../../core/network/supabase_api.dart';
import '../../domain/models/building.dart';
import '../../domain/models/property.dart';
import '../../domain/models/property_filters.dart';
import '../../domain/repositories/property_repository.dart';
import 'columns.dart';

class PropertyRepositoryImpl implements PropertyRepository {
  const PropertyRepositoryImpl(this._api);

  static const int pageSize = 20;
  static const int _mostFeatured = 24;
  static const int _recentHomes = 250;
  static const String _approved = 'in.(published,rented,sold)';

  final SupabaseApi _api;

  @override
  Future<PropertyPage> search(PropertyFilters filters, {Property? after}) async {
    final rows = await _api.call(
      'search_homes',
      arguments: {
        'filters': filters.toSearch(),
        'sort': filters.sort.apiName,
        // One more than is shown, to know whether another page follows.
        'page_size': pageSize + 1,
        if (after != null) ...{'after_value': _cursorOf(after, filters.sort), 'after_id': after.id},
      },
      query: {'select': Columns.property, 'order': filters.sort.order, 'photos.order': 'position'},
    );
    return (
      properties: rows.take(pageSize).map(Property.fromJson).toList(),
      hasMore: rows.length > pageSize,
    );
  }

  /// Dart keeps the microseconds of a moment, and the database compares them.
  static String _cursorOf(Property property, PropertySort sort) => switch (sort) {
    PropertySort.confirmed => property.confirmedAt.toUtc().toIso8601String(),
    PropertySort.priceLow || PropertySort.priceHigh => '${property.price}',
    PropertySort.size => '${property.sizeSqm}',
  };

  @override
  Future<List<BuildingMatch>> countByBuilding(PropertyFilters filters) async {
    final rows = await _api.call('search_buildings', arguments: {'filters': filters.toSearch()});
    return rows.map(BuildingMatch.fromJson).toList();
  }

  @override
  Future<List<Property>> featured(String cityId) async {
    final rows = await _api.select(
      'listings',
      query: {
        // Joined a second time, because the filter on it must not change what `building` holds.
        'select': '${Columns.property},place:buildings!inner(city_id)',
        'place.city_id': 'eq.$cityId',
        'featured_at': 'not.is.null',
        ..._available(),
        'order': 'featured_at.desc',
        'photos.order': 'position',
        'limit': '$_mostFeatured',
      },
    );
    return rows.map(Property.fromJson).toList();
  }

  @override
  Future<Property?> findBySlug(String slug) async {
    final rows = await _api.select(
      'listings',
      query: {
        'select': Columns.propertyWithAgent,
        'slug': 'eq.$slug',
        'status': _approved,
        'photos.order': 'position',
        'limit': '1',
      },
    );
    return rows.isEmpty ? null : Property.fromJson(rows.first);
  }

  @override
  Future<List<Property>> findBySlugs(Iterable<String> slugs) async {
    if (slugs.isEmpty) return const [];
    final rows = await _api.select(
      'listings',
      query: {
        'select': Columns.property,
        'slug': 'in.(${slugs.join(',')})',
        'status': _approved,
        'photos.order': 'position',
      },
    );
    return rows.map(Property.fromJson).toList();
  }

  @override
  Future<List<Property>> inBuilding(String buildingId) async {
    final rows = await _api.select(
      'listings',
      query: {
        'select': Columns.property,
        'building_id': 'eq.$buildingId',
        ..._available(),
        'order': 'floor.desc.nullslast,price',
        'photos.order': 'position',
      },
    );
    return rows.map(Property.fromJson).toList();
  }

  @override
  Future<List<Cover>> covers(String cityId) async {
    final rows = await _api.select(
      'listings',
      query: {
        'select':
            'building_id,place:buildings!inner(city_id),photos:listing_photos!inner(${Columns.photo})',
        'place.city_id': 'eq.$cityId',
        'photos.position': 'eq.0',
        ..._available(),
        'order': 'confirmed_at.desc',
        'limit': '$_recentHomes',
      },
    );
    return [
      for (final row in rows)
        for (final photo in (row['photos'] as List).cast<Json>())
          (buildingId: row['building_id'] as String, photo: PropertyPhoto.fromJson(photo)),
    ];
  }

  static Map<String, String> _available() {
    final windowStart = DateTime.now().toUtc().subtract(Property.confirmationWindow);
    return {'status': 'eq.published', 'confirmed_at': 'gt.${windowStart.toIso8601String()}'};
  }
}
