import 'package:freezed_annotation/freezed_annotation.dart';

import 'site_settings.dart';

part 'site_page.freezed.dart';
part 'site_page.g.dart';

/// A page written by the team, e.g. the privacy policy.
@freezed
abstract class SitePage with _$SitePage {
  const SitePage._();

  const factory SitePage({
    required String id,
    required Map<String, String> title,
    @Default(<String, String>{}) Map<String, String> body,

    /// Not legally reviewed yet.
    @Default(false) bool isDraft,
    DateTime? updatedAt,
  }) = _SitePage;

  factory SitePage.fromJson(Map<String, dynamic> json) => _$SitePageFromJson(json);

  /// Pages to link next to any form that collects personal data.
  static const Set<String> policies = {'privacy', 'terms'};

  String titleIn(String languageCode) => wordsIn(title, languageCode) ?? id;

  String bodyIn(String languageCode) => wordsIn(body, languageCode) ?? '';
}
