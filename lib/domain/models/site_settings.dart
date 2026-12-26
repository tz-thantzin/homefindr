import 'package:freezed_annotation/freezed_annotation.dart';

part 'site_settings.freezed.dart';
part 'site_settings.g.dart';

/// What the team decides about the site itself.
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

    /// News from the people behind the site, by language.
    @Default(<String, String>{}) Map<String, String> notice,
    @Default(false) bool isNoticeShown,

    /// A page of this site when it starts with a slash.
    String? noticeUrl,

    /// Parts of the front page that are switched off.
    @Default(<String>[]) List<String> hiddenSections,

    /// The homes are invented, and the foot of every page has to say so.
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

/// What the team wrote in one language. English stands in for one that nobody has written yet.
String? wordsIn(Map<String, String> words, String languageCode) {
  final own = words[languageCode] ?? '';
  final text = own.isEmpty ? words['en'] ?? '' : own;
  return text.isEmpty ? null : text;
}
