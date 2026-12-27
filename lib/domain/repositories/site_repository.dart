import '../models/site_page.dart';
import '../models/site_settings.dart';

abstract interface class SiteRepository {
  Future<SiteSettings> settings();

  /// Titles only, in display order.
  Future<List<SitePage>> pages();

  /// Null if the page doesn't exist or is hidden.
  Future<SitePage?> page(String id);
}
