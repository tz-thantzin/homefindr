import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/models/property_filters.dart';
import '../../domain/models/saved_search.dart';
import '../../domain/models/sent_enquiry.dart';
import 'api_providers.dart';
import 'session_provider.dart';

/// The searches of whoever is signed in.
class SavedSearchesNotifier extends AsyncNotifier<List<SavedSearch>> {
  @override
  Future<List<SavedSearch>> build() {
    ref.watch(sessionProvider.select((session) => session?.userId));
    return ref.watch(visitorRepositoryProvider).savedSearches();
  }

  Future<SaveSearchResult> save(PropertyFilters filters, {required bool emailsAlerts}) async {
    final result = await ref
        .read(visitorRepositoryProvider)
        .saveSearch(filters, emailsAlerts: emailsAlerts);
    if (ref.mounted) ref.invalidateSelf();
    return result;
  }

  Future<void> setAlerts(SavedSearch search, {required bool emailsAlerts}) => _change(
    [
      for (final other in state.value ?? const <SavedSearch>[])
        other.id == search.id
            ? SavedSearch(id: other.id, filters: other.filters, emailsAlerts: emailsAlerts)
            : other,
    ],
    () =>
        ref.read(visitorRepositoryProvider).setSearchAlerts(search.id, emailsAlerts: emailsAlerts),
  );

  Future<void> remove(SavedSearch search) => _change([
    for (final other in state.value ?? const <SavedSearch>[])
      if (other.id != search.id) other,
  ], () => ref.read(visitorRepositoryProvider).forgetSearch(search.id));

  /// Shows the change at once, and what the server really has if it says no.
  Future<void> _change(List<SavedSearch> searches, Future<void> Function() send) async {
    state = AsyncData(searches);
    try {
      await send();
    } on Exception {
      if (ref.mounted) ref.invalidateSelf();
    }
  }
}

final savedSearchesProvider =
    AsyncNotifierProvider.autoDispose<SavedSearchesNotifier, List<SavedSearch>>(
      SavedSearchesNotifier.new,
    );

final sentEnquiriesProvider = FutureProvider.autoDispose<List<SentEnquiry>>((ref) async {
  final userId = ref.watch(sessionProvider.select((session) => session?.userId));
  if (userId == null) return const [];
  return ref.watch(visitorRepositoryProvider).sentEnquiries(userId);
});
