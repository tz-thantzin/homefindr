// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'building.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Area _$AreaFromJson(Map<String, dynamic> json) => _Area(
  id: json['id'] as String,
  nameEn: json['name_en'] as String,
  nameTh: json['name_th'] as String,
);

_Building _$BuildingFromJson(Map<String, dynamic> json) => _Building(
  id: json['id'] as String,
  nameEn: json['name_en'] as String,
  nameTh: json['name_th'] as String,
  cityId: json['city_id'] as String,
  lat: (json['lat'] as num).toDouble(),
  lon: (json['lon'] as num).toDouble(),
  floors: (json['floors'] as num).toInt(),
  unitsPerFloor: (json['units_per_floor'] as num).toInt(),
  builtIn: (json['built_in'] as num).toInt(),
  crown: $enumDecode(_$CrownEnumMap, json['crown'], unknownValue: Crown.tank),
  glazing: $enumDecode(_$GlazingEnumMap, json['glazing'], unknownValue: Glazing.punched),
  facilities:
      (json['facilities'] as List<dynamic>?)?.map((e) => e as String).toList() ?? const <String>[],
  stationId: json['station_id'] as String?,
  metresToStation: (json['metres_to_station'] as num?)?.toInt(),
  metresToShoppingCenter: (json['metres_to_shopping_center'] as num?)?.toInt(),
  district: json['area'] == null ? null : Area.fromJson(json['area'] as Map<String, dynamic>),
  shoppingCenter: json['center'] == null
      ? null
      : Area.fromJson(json['center'] as Map<String, dynamic>),
  station: json['station'] == null
      ? null
      : Station.fromJson(json['station'] as Map<String, dynamic>),
);

const _$CrownEnumMap = {
  Crown.tank: 'tank',
  Crown.steps: 'steps',
  Crown.slope: 'slope',
  Crown.mast: 'mast',
};

const _$GlazingEnumMap = {
  Glazing.punched: 'punched',
  Glazing.ribbon: 'ribbon',
  Glazing.tall: 'tall',
};

_BuildingMatch _$BuildingMatchFromJson(Map<String, dynamic> json) => _BuildingMatch(
  buildingId: json['building_id'] as String,
  homes: (json['homes'] as num).toInt(),
  lowestPrice: (json['lowest_price'] as num).toInt(),
);
