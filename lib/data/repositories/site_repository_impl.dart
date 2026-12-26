import '../../core/network/supabase_api.dart';
import '../../domain/models/site_page.dart';
import '../../domain/models/site_settings.dart';
import '../../domain/repositories/site_repository.dart';

class SiteRepositoryImpl implements SiteRepository {
  const SiteRepositoryImpl(this._api);

  final SupabaseApi _api;

  @override
  Future<SiteSettings> settings() async {
    final rows = await _api.select(
      'site_settings',
      query: {
        'select':
            'phone,email,line_url,facebook_url,instagram_url,address,notice,notice_url,'
            'is_notice_shown,hidden_sections,is_preview',
        'limit': '1',
      },
    );
    return rows.isEmpty ? const SiteSettings() : SiteSettings.fromJson(rows.first);
  }

  @override
  Future<List<SitePage>> pages() async {
    final rows = await _api.select(
      'site_pages',
      query: {'select': 'id,title', 'is_shown': 'is.true', 'order': 'position,id'},
    );
    return rows.map(SitePage.fromJson).toList();
  }

  @override
  Future<SitePage?> page(String id) async {
    final rows = await _api.select(
      'site_pages',
      query: {
        'select': 'id,title,body,is_draft,updated_at',
        'id': 'eq.$id',
        'is_shown': 'is.true',
        'limit': '1',
      },
    );
    return rows.isEmpty ? null : SitePage.fromJson(rows.first);
  }
}
