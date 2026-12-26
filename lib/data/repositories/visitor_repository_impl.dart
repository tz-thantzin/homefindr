import 'dart:convert';

import '../../core/network/api_exception.dart';
import '../../core/network/supabase_api.dart';
import '../../domain/models/property.dart';
import '../../domain/models/property_filters.dart';
import '../../domain/models/saved_search.dart';
import '../../domain/models/sent_enquiry.dart';
import '../../domain/repositories/visitor_repository.dart';
import 'columns.dart';

/// Each request acts as the person who is signed in, so row level security keeps everyone to their
/// own rows.
class VisitorRepositoryImpl implements VisitorRepository {
  const VisitorRepositoryImpl(this._api);

  final SupabaseApi _api;

  @override
  Future<Set<String>> savedHomeIds() async {
    final rows = await _api.select('saved_listings', query: {'select': 'listing_id'});
    return {for (final row in rows) row['listing_id'] as String};
  }

  @override
  Future<SavedHomes> savedHomes() async {
    final rows = await _api.select(
      'saved_listings',
      query: {
        'select': 'saved_at,listing:listings(${Columns.property})',
        'order': 'saved_at.desc',
        'listing.photos.order': 'position',
      },
    );
    final homes = [
      for (final row in rows)
        if (row['listing'] case final Json listing) Property.fromJson(listing),
    ];
    return (homes: homes, hidden: rows.length - homes.length);
  }

  @override
  Future<void> saveHome(String propertyId) async {
    try {
      await _api.add('saved_listings', {'listing_id': propertyId});
    } on ApiException catch (error) {
      if (error.code != ApiException.duplicate) rethrow;
    }
  }

  @override
  Future<void> forgetHome(String propertyId) =>
      _api.delete('saved_listings', where: {'listing_id': 'eq.$propertyId'});

  @override
  Future<List<SavedSearch>> savedSearches() async {
    final rows = await _api.select(
      'saved_searches',
      query: {'select': 'id,filters,emails_alerts', 'order': 'created_at.desc'},
    );
    return [
      for (final row in rows)
        SavedSearch(
          id: row['id'] as String,
          filters: PropertyFilters.fromSearch(row['filters'] as Json),
          emailsAlerts: row['emails_alerts'] as bool,
        ),
    ];
  }

  @override
  Future<SaveSearchResult> saveSearch(PropertyFilters filters, {required bool emailsAlerts}) async {
    final search = filters.toSearch();
    try {
      await _api.add('saved_searches', {'filters': search, 'emails_alerts': emailsAlerts});
    } on ApiException catch (error) {
      if (error.code == ApiException.conflict) return SaveSearchResult.full;
      if (error.code != ApiException.duplicate) rethrow;
      await _api.update(
        'saved_searches',
        {'emails_alerts': emailsAlerts},
        where: {'filters': 'eq.${jsonEncode(search)}'},
      );
    }
    return SaveSearchResult.saved;
  }

  @override
  Future<void> setSearchAlerts(String searchId, {required bool emailsAlerts}) =>
      _api.update('saved_searches', {'emails_alerts': emailsAlerts}, where: {'id': 'eq.$searchId'});

  @override
  Future<void> forgetSearch(String searchId) =>
      _api.delete('saved_searches', where: {'id': 'eq.$searchId'});

  /// An agent can also read what others wrote to them, so the sender is named here.
  @override
  Future<List<SentEnquiry>> sentEnquiries(String userId) async {
    final rows = await _api.select(
      'enquiries',
      query: {
        'select':
            'id,message,created_at,listing:listings(slug,building:buildings(name_en,name_th)),'
            'project:projects(slug,name_en,name_th)',
        'seeker_id': 'eq.$userId',
        'order': 'created_at.desc',
      },
    );
    return rows.map(SentEnquiry.fromJson).toList();
  }

  @override
  Future<Map<String, Object?>> accountData(String userId) async {
    final (profiles, homes, searches, enquiries) = await (
      _api.select('profiles', query: {'select': 'preferred_locale,created_at', 'limit': '1'}),
      _api.select('saved_listings', query: {'select': 'saved_at,listing:listings(slug)'}),
      _api.select(
        'saved_searches',
        query: {'select': 'filters,emails_alerts,alerts_asked_at,created_at'},
      ),
      _api.select(
        'enquiries',
        query: {
          'select':
              'name,contact,message,consented_at,state,created_at,listing:listings(slug),'
              'project:projects(slug)',
          'seeker_id': 'eq.$userId',
        },
      ),
    ).wait;
    return {
      'profile': profiles.firstOrNull,
      'savedHomes': homes,
      'savedSearches': searches,
      'enquiries': enquiries,
    };
  }
}
