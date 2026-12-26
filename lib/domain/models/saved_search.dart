import 'property_filters.dart';

/// A search somebody keeps, and whether it may send emails about new homes.
class SavedSearch {
  const SavedSearch({required this.id, required this.filters, required this.emailsAlerts});

  final String id;
  final PropertyFilters filters;
  final bool emailsAlerts;
}

enum SaveSearchResult {
  saved,

  /// Thirty is the most.
  full,
}
