import '../../core/network/supabase_api.dart';
import '../../domain/models/building.dart';
import '../../domain/models/city.dart';
import '../../domain/models/place.dart';
import '../../domain/models/transit.dart';
import '../../domain/repositories/place_repository.dart';
import 'columns.dart';

class PlaceRepositoryImpl implements PlaceRepository {
  const PlaceRepositoryImpl(this._api);

  final SupabaseApi _api;

  @override
  Future<List<City>> cities() async {
    final rows = await _api.select(
      'cities',
      query: {
        'select': 'id,country,currency,name_en,name_th,name_my,name_ja,lat,lon,is_open',
        'is_open': 'is.true',
        'order': 'position,id',
      },
    );
    return rows.map(City.fromJson).toList();
  }

  @override
  Future<CityMap> cityMap(String cityId) async {
    final (lines, links, buildings, malls) = await (
      _api.select(
        'transit_lines',
        query: {
          'select':
              'id,name_en,name_th,colour,stops:line_stops(station:stations(${Columns.station}))',
          'city_id': 'eq.$cityId',
          'order': 'position',
          'stops.order': 'stop_order',
        },
      ),
      _api.select('station_links', query: {'select': 'from_id,to_id,stops'}),
      _api.select(
        'buildings',
        query: {'select': Columns.building, 'city_id': 'eq.$cityId', 'order': 'name_en'},
      ),
      _api.select(
        'shopping_centers',
        query: {'select': Columns.area, 'city_id': 'eq.$cityId', 'order': 'name_en'},
      ),
    ).wait;
    return CityMap(
      lines: lines.map(TransitLine.fromJson).toList(),
      links: links.map(StationLink.fromJson).toList(),
      buildings: buildings.map(Building.fromJson).toList(),
      malls: malls.map(Area.fromJson).toList(),
    );
  }

  @override
  Future<Building?> building(String id) async {
    final rows = await _api.select(
      'buildings',
      query: {'select': Columns.buildingWithStation, 'id': 'eq.$id', 'limit': '1'},
    );
    return rows.isEmpty ? null : Building.fromJson(rows.first);
  }
}
