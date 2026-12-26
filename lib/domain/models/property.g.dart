// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'property.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PropertyPhoto _$PropertyPhotoFromJson(Map<String, dynamic> json) => _PropertyPhoto(
  path: json['path'] as String,
  altEn: json['alt_en'] as String,
  altTh: json['alt_th'] as String,
  placeholderColour: json['placeholder_colour'] as String,
);

_Agent _$AgentFromJson(Map<String, dynamic> json) => _Agent(
  name: json['name'] as String,
  languages:
      (json['languages'] as List<dynamic>?)?.map((e) => e as String).toList() ?? const <String>[],
  verifiedAt: json['verified_at'] == null ? null : DateTime.parse(json['verified_at'] as String),
  agencyName: _readAgencyName(json, 'agency_name') as String?,
);

_Property _$PropertyFromJson(Map<String, dynamic> json) => _Property(
  id: json['id'] as String,
  slug: json['slug'] as String,
  deal: $enumDecode(_$DealEnumMap, json['deal']),
  status: $enumDecode(_$PropertyStatusEnumMap, json['status'], unknownValue: PropertyStatus.hidden),
  confirmedAt: DateTime.parse(json['confirmed_at'] as String),
  price: (json['price'] as num).toInt(),
  bedrooms: (json['bedrooms'] as num).toInt(),
  bathrooms: (json['bathrooms'] as num).toInt(),
  sizeSqm: (json['size_sqm'] as num).toDouble(),
  furnishing: $enumDecode(_$FurnishingEnumMap, json['furnishing']),
  petsAllowed: json['pets_allowed'] as bool,
  building: Building.fromJson(json['building'] as Map<String, dynamic>),
  photos:
      (json['photos'] as List<dynamic>?)
          ?.map((e) => PropertyPhoto.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <PropertyPhoto>[],
  floor: (json['floor'] as num?)?.toInt(),
  facing: json['facing'] as String?,
  quota: json['quota'] as String?,
  advanceMonths: (json['advance_months'] as num?)?.toInt(),
  depositMonths: (json['deposit_months'] as num?)?.toInt(),
  agentFee: (json['agent_fee'] as num?)?.toInt(),
  minimumLeaseMonths: (json['minimum_lease_months'] as num?)?.toInt(),
  bookingDeposit: (json['booking_deposit'] as num?)?.toInt(),
  downPaymentPercent: (json['down_payment_percent'] as num?)?.toInt(),
  lineId: _readLineId(json, 'line_id') as String?,
  agent: json['agent'] == null ? null : Agent.fromJson(json['agent'] as Map<String, dynamic>),
);

const _$DealEnumMap = {Deal.rent: 'rent', Deal.sale: 'sale'};

const _$PropertyStatusEnumMap = {
  PropertyStatus.published: 'published',
  PropertyStatus.rented: 'rented',
  PropertyStatus.sold: 'sold',
  PropertyStatus.hidden: 'hidden',
};

const _$FurnishingEnumMap = {
  Furnishing.furnished: 'furnished',
  Furnishing.partly: 'partly',
  Furnishing.unfurnished: 'unfurnished',
};
