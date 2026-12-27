import 'package:freezed_annotation/freezed_annotation.dart';

part 'site_settings.freezed.dart';
part 'site_settings.g.dart';

/// Site-wide settings managed by the team.
@freezed
abstract class SiteSettings with _$SiteSettings {
  const SiteSettings._();

  const factory SiteSettings({
    String? phone,
    String? email,
    String? lineUrl,
    String? facebookUrl,
    String? instagramUrl,
    @Default(<String, String>{}) Map<String, String> address,

    /// Announcement banner text by language.
    @Default(<String, String>{}) Map<String, String> notice,
    @Default(false) bool isNoticeShown,

    /// Internal link if it starts with a slash.
    String? noticeUrl,

    /// Home page sections that are switched off.
    @Default(<String>[]) List<String> hiddenSections,

    /// Listings are sample data, and the footer has to say so.
    @Default(true) bool isPreview,
  }) = _SiteSettings;

  factory SiteSettings.fromJson(Map<String, dynamic> json) => _$SiteSettingsFromJson(json);

  String? addressIn(String languageCode) => wordsIn(address, languageCode);

  String? noticeIn(String languageCode) => isNoticeShown ? wordsIn(notice, languageCode) : null;

  bool get hasContact =>
      [phone, email, lineUrl, facebookUrl, instagramUrl].any((value) => value != null) ||
      address.values.any((text) => text.isNotEmpty);

  bool shows(String section) => !hiddenSections.contains(section);
}

/// Picks the text for a language, falling back to English. Null if there's neither.
String? wordsIn(Map<String, String> words, String languageCode) {
  final own = words[languageCode] ?? '';
  final text = own.isEmpty ? words['en'] ?? '' : own;
  return text.isEmpty ? null : text;
}
