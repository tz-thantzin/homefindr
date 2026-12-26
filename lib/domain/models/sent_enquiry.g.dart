// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sent_enquiry.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Names _$NamesFromJson(Map<String, dynamic> json) =>
    _Names(nameEn: json['name_en'] as String, nameTh: json['name_th'] as String);

_EnquiredHome _$EnquiredHomeFromJson(Map<String, dynamic> json) => _EnquiredHome(
  slug: json['slug'] as String,
  building: Names.fromJson(json['building'] as Map<String, dynamic>),
);

_EnquiredProject _$EnquiredProjectFromJson(Map<String, dynamic> json) => _EnquiredProject(
  slug: json['slug'] as String,
  nameEn: json['name_en'] as String,
  nameTh: json['name_th'] as String,
);

_SentEnquiry _$SentEnquiryFromJson(Map<String, dynamic> json) => _SentEnquiry(
  id: json['id'] as String,
  message: json['message'] as String,
  sentAt: DateTime.parse(json['created_at'] as String),
  home: json['listing'] == null
      ? null
      : EnquiredHome.fromJson(json['listing'] as Map<String, dynamic>),
  project: json['project'] == null
      ? null
      : EnquiredProject.fromJson(json['project'] as Map<String, dynamic>),
);
