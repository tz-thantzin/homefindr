// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'project.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Project _$ProjectFromJson(Map<String, dynamic> json) => _Project(
  id: json['id'] as String,
  slug: json['slug'] as String,
  nameEn: json['name_en'] as String,
  nameTh: json['name_th'] as String,
  kind: json['kind'] as String,
  cityId: json['city_id'] as String,
  lat: (json['lat'] as num).toDouble(),
  lon: (json['lon'] as num).toDouble(),
  priceFrom: (json['price_from'] as num).toInt(),
  sellsToForeigners: json['sells_to_foreigners'] as bool,
  isReady: json['is_ready'] as bool,
  confirmedAt: DateTime.parse(json['confirmed_at'] as String),
  about:
      (json['about'] as Map<String, dynamic>?)?.map((k, e) => MapEntry(k, e as String)) ??
      const <String, String>{},
  facilities:
      (json['facilities'] as List<dynamic>?)?.map((e) => e as String).toList() ?? const <String>[],
  photos:
      (json['photos'] as List<dynamic>?)
          ?.map((e) => PropertyPhoto.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <PropertyPhoto>[],
  district: json['area'] == null ? null : Area.fromJson(json['area'] as Map<String, dynamic>),
  developer: json['developer'] as String?,
  bedroomsFrom: (json['bedrooms_from'] as num?)?.toInt(),
  bedroomsTo: (json['bedrooms_to'] as num?)?.toInt(),
  sizeFrom: (json['size_from'] as num?)?.toDouble(),
  sizeTo: (json['size_to'] as num?)?.toDouble(),
  homes: (json['homes'] as num?)?.toInt(),
  floors: (json['floors'] as num?)?.toInt(),
  readyOn: json['ready_on'] == null ? null : DateTime.parse(json['ready_on'] as String),
  bookingFee: (json['booking_fee'] as num?)?.toInt(),
  downPaymentPercent: (json['down_payment_percent'] as num?)?.toInt(),
  installmentPercent: (json['installment_percent'] as num?)?.toInt(),
  installmentMonths: (json['installment_months'] as num?)?.toInt(),
  installmentInterest: (json['installment_interest'] as num?)?.toDouble(),
);
