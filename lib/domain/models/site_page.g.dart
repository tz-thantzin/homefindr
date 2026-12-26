// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'site_page.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SitePage _$SitePageFromJson(Map<String, dynamic> json) => _SitePage(
  id: json['id'] as String,
  title: Map<String, String>.from(json['title'] as Map),
  body:
      (json['body'] as Map<String, dynamic>?)?.map((k, e) => MapEntry(k, e as String)) ??
      const <String, String>{},
  isDraft: json['is_draft'] as bool? ?? false,
  updatedAt: json['updated_at'] == null ? null : DateTime.parse(json['updated_at'] as String),
);
