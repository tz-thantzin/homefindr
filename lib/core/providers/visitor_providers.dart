import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/models/property_filters.dart';
import '../../domain/models/saved_search.dart';
import '../../domain/models/sent_enquiry.dart';
import 'api_providers.dart';
import 'session_provider.dart';

/// Saved searches of the signed-in user.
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

  Future<void> setAlerts(SavedSearch search, {required bool emailsAlerts}) {
    final updated = SavedSearch(id: search.id, filters: search.filters, emailsAlerts: emailsAlerts);
    return _updateOptimistically(
      [for (final other in _searches) other.id == search.id ? updated : other],
      () => ref
          .read(visitorRepositoryProvider)
          .setSearchAlerts(search.id, emailsAlerts: emailsAlerts),
    );
  }

  Future<void> remove(SavedSearch search) {
    return _updateOptimistically(
      _searches.where((other) => other.id != search.id).toList(),
      () => ref.read(visitorRepositoryProvider).forgetSearch(search.id),
    );
  }

  List<SavedSearch> get _searches => state.value ?? const [];

  /// Applies the change optimistically, and reloads from the server if the request fails.
  Future<void> _updateOptimistically(
    List<SavedSearch> searches,
    Future<void> Function() send,
  ) async {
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
