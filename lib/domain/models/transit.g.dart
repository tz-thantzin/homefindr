// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'transit.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Station _$StationFromJson(Map<String, dynamic> json) => _Station(
  id: json['id'] as String,
  nameEn: json['name_en'] as String,
  nameTh: json['name_th'] as String,
  lat: (json['lat'] as num).toDouble(),
  lon: (json['lon'] as num).toDouble(),
);

_TransitLine _$TransitLineFromJson(Map<String, dynamic> json) => _TransitLine(
  id: json['id'] as String,
  nameEn: json['name_en'] as String,
  nameTh: json['name_th'] as String,
  colour: json['colour'] as String,
  stations: _stationsOfStops(json['stops'] as List),
);

_StationLink _$StationLinkFromJson(Map<String, dynamic> json) => _StationLink(
  fromId: json['from_id'] as String,
  toId: json['to_id'] as String,
  stops: (json['stops'] as num).toInt(),
);
