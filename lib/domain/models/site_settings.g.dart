// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'site_settings.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SiteSettings _$SiteSettingsFromJson(Map<String, dynamic> json) => _SiteSettings(
  phone: json['phone'] as String?,
  email: json['email'] as String?,
  lineUrl: json['line_url'] as String?,
  facebookUrl: json['facebook_url'] as String?,
  instagramUrl: json['instagram_url'] as String?,
  address:
      (json['address'] as Map<String, dynamic>?)?.map((k, e) => MapEntry(k, e as String)) ??
      const <String, String>{},
  notice:
      (json['notice'] as Map<String, dynamic>?)?.map((k, e) => MapEntry(k, e as String)) ??
      const <String, String>{},
  isNoticeShown: json['is_notice_shown'] as bool? ?? false,
  noticeUrl: json['notice_url'] as String?,
  hiddenSections:
      (json['hidden_sections'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const <String>[],
  isPreview: json['is_preview'] as bool? ?? true,
);
