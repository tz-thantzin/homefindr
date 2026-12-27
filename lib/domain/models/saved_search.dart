import 'property_filters.dart';

/// A saved search, optionally with email alerts for new homes.
class SavedSearch {
  const SavedSearch({required this.id, required this.filters, required this.emailsAlerts});

  final String id;
  final PropertyFilters filters;
  final bool emailsAlerts;
}

enum SaveSearchResult {
  saved,

  /// The account already has the maximum of 30.
  full,
}
