import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/models/session.dart';
import '../../domain/repositories/visitor_repository.dart';
import 'api_providers.dart';
import 'session_provider.dart';

/// The ids of the homes that whoever is signed in has saved.
class FavoritesNotifier extends Notifier<Set<String>> {
  @override
  Set<String> build() {
    final isSignedIn = ref.watch(sessionProvider.select((session) => session != null));
    if (isSignedIn) _load();
    return const {};
  }

  Future<void> _load() async {
    try {
      final ids = await ref.read(visitorRepositoryProvider).savedHomeIds();
      if (ref.mounted) state = {...ids, ...state};
    } on Exception {
      // Offline, perhaps. The hearts stay empty, and saving still works.
    }
  }

  /// Throws [SignedOut] when there is nobody to save it for.
  Future<void> toggle(String propertyId) async {
    if (ref.read(sessionProvider) == null) throw const SignedOut();
    final isWanted = !state.contains(propertyId);
    // The heart answers at once, and goes back if the server says no.
    _show(propertyId, isWanted: isWanted);
    final repository = ref.read(visitorRepositoryProvider);
    try {
      await (isWanted ? repository.saveHome(propertyId) : repository.forgetHome(propertyId));
      ref.invalidate(savedHomesProvider);
    } on Exception catch (error) {
      if (ref.mounted) _show(propertyId, isWanted: !isWanted);
      if (error is SignedOut) rethrow;
    }
  }

  void _show(String propertyId, {required bool isWanted}) {
    state = isWanted ? {...state, propertyId} : ({...state}..remove(propertyId));
  }
}

final favoritesProvider = NotifierProvider<FavoritesNotifier, Set<String>>(FavoritesNotifier.new);

/// The saved homes themselves, so that a price or a status is always today's.
final savedHomesProvider = FutureProvider.autoDispose<SavedHomes>((ref) {
  ref.watch(sessionProvider.select((session) => session?.userId));
  return ref.watch(visitorRepositoryProvider).savedHomes();
});
