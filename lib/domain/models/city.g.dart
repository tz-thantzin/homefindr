// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'city.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_City _$CityFromJson(Map<String, dynamic> json) => _City(
  id: json['id'] as String,
  country: json['country'] as String,
  currency: $enumDecode(_$CurrencyEnumMap, json['currency']),
  nameEn: json['name_en'] as String,
  nameTh: json['name_th'] as String,
  nameMy: json['name_my'] as String,
  nameJa: json['name_ja'] as String,
  lat: (json['lat'] as num).toDouble(),
  lon: (json['lon'] as num).toDouble(),
  isOpen: json['is_open'] as bool,
);

const _$CurrencyEnumMap = {Currency.thb: 'THB', Currency.mmk: 'MMK'};
