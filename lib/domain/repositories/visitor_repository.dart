import '../models/property.dart';
import '../models/property_filters.dart';
import '../models/saved_search.dart';
import '../models/sent_enquiry.dart';

/// The homes somebody saved. A paused one is hidden from everyone, so only their number is known.
typedef SavedHomes = ({List<Property> homes, int hidden});

/// What belongs to the person who is signed in. Every call throws `SignedOut` when nobody is.
abstract interface class VisitorRepository {
  Future<Set<String>> savedHomeIds();

  /// The last one saved comes first.
  Future<SavedHomes> savedHomes();
  Future<void> saveHome(String propertyId);
  Future<void> forgetHome(String propertyId);

  Future<List<SavedSearch>> savedSearches();

  /// Saving the same search again only changes whether it sends emails.
  Future<SaveSearchResult> saveSearch(PropertyFilters filters, {required bool emailsAlerts});
  Future<void> setSearchAlerts(String searchId, {required bool emailsAlerts});
  Future<void> forgetSearch(String searchId);

  Future<List<SentEnquiry>> sentEnquiries(String userId);

  /// Everything the site keeps about them, as the API gives it.
  Future<Map<String, Object?>> accountData(String userId);
}
