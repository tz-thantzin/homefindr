import '../models/property.dart';
import '../models/property_filters.dart';
import '../models/saved_search.dart';
import '../models/sent_enquiry.dart';

/// Saved homes. Paused listings can't be read, so `hidden` only counts them.
typedef SavedHomes = ({List<Property> homes, int hidden});

/// Data of the signed-in user. Every call throws `SignedOut` if there's no session.
abstract interface class VisitorRepository {
  Future<Set<String>> savedHomeIds();

  /// Most recently saved first.
  Future<SavedHomes> savedHomes();
  Future<void> saveHome(String propertyId);
  Future<void> forgetHome(String propertyId);

  Future<List<SavedSearch>> savedSearches();

  /// Saving an existing search only updates its alert setting.
  Future<SaveSearchResult> saveSearch(PropertyFilters filters, {required bool emailsAlerts});
  Future<void> setSearchAlerts(String searchId, {required bool emailsAlerts});
  Future<void> forgetSearch(String searchId);

  Future<List<SentEnquiry>> sentEnquiries(String userId);

  /// Everything we store about the user, for the data export.
  Future<Map<String, Object?>> accountData(String userId);
}
