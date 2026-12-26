import 'package:freezed_annotation/freezed_annotation.dart';

import '../../core/utils/geo.dart';
import 'named.dart';
import 'transit.dart';

part 'building.freezed.dart';
part 'building.g.dart';

enum Crown { tank, steps, slope, mast }

enum Glazing { punched, ribbon, tall }

/// A district or a shopping center, where only the name matters.
@freezed
abstract class Area with _$Area implements Named {
  const factory Area({required String id, required String nameEn, required String nameTh}) = _Area;

  factory Area.fromJson(Map<String, dynamic> json) => _$AreaFromJson(json);
}

@freezed
abstract class Building with _$Building implements Named {
  const Building._();

  const factory Building({
    required String id,
    required String nameEn,
    required String nameTh,
    required String cityId,
    required double lat,
    required double lon,
    required int floors,
    required int unitsPerFloor,
    required int builtIn,
    @JsonKey(unknownEnumValue: Crown.tank) required Crown crown,
    @JsonKey(unknownEnumValue: Glazing.punched) required Glazing glazing,
    @Default(<String>[]) List<String> facilities,
    String? stationId,
    int? metresToStation,
    int? metresToShoppingCenter,
    @JsonKey(name: 'area') Area? district,
    @JsonKey(name: 'center') Area? shoppingCenter,

    /// Only a home brings the whole station along.
    Station? station,
  }) = _Building;

  factory Building.fromJson(Map<String, dynamic> json) => _$BuildingFromJson(json);

  GeoPoint get position => (lat: lat, lon: lon);
}

/// How many homes a search finds in one building, and the lowest price there.
@freezed
abstract class BuildingMatch with _$BuildingMatch {
  const factory BuildingMatch({
    required String buildingId,
    required int homes,
    required int lowestPrice,
  }) = _BuildingMatch;

  factory BuildingMatch.fromJson(Map<String, dynamic> json) => _$BuildingMatchFromJson(json);
}
