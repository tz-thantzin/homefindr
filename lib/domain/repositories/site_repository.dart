import '../models/site_page.dart';
import '../models/site_settings.dart';

abstract interface class SiteRepository {
  Future<SiteSettings> settings();

  /// The titles alone, in the order the team chose.
  Future<List<SitePage>> pages();

  /// Null when there is no such page, or when it is switched off.
  Future<SitePage?> page(String id);
}
