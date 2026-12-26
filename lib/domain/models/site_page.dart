import 'package:freezed_annotation/freezed_annotation.dart';

import 'site_settings.dart';

part 'site_page.freezed.dart';
part 'site_page.g.dart';

/// Words that the team wrote, such as the privacy policy.
@freezed
abstract class SitePage with _$SitePage {
  const SitePage._();

  const factory SitePage({
    required String id,
    required Map<String, String> title,
    @Default(<String, String>{}) Map<String, String> body,

    /// Nobody with the right training has checked it yet.
    @Default(false) bool isDraft,
    DateTime? updatedAt,
  }) = _SitePage;

  factory SitePage.fromJson(Map<String, dynamic> json) => _$SitePageFromJson(json);

  /// The two that belong beside each form that asks for personal details.
  static const Set<String> policies = {'privacy', 'terms'};

  String titleIn(String languageCode) => wordsIn(title, languageCode) ?? id;

  String bodyIn(String languageCode) => wordsIn(body, languageCode) ?? '';
}
