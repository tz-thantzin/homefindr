import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/models/session.dart';
import '../../domain/repositories/visitor_repository.dart';
import 'api_providers.dart';
import 'session_provider.dart';

/// IDs of the homes the signed-in user has saved.
class FavoritesNotifier extends Notifier<Set<String>> {
  @override
  Set<String> build() {
    final isSignedIn = ref.watch(sessionProvider.select((session) => session != null));
    if (isSignedIn) unawaited(_load());
    return const {};
  }

  Future<void> _load() async {
    try {
      final ids = await ref.read(visitorRepositoryProvider).savedHomeIds();
      if (ref.mounted) state = {...ids, ...state};
    } on Exception {
      // Probably offline. Hearts stay empty, but saving still works.
    }
  }

  /// Throws [SignedOut] if nobody is signed in.
  Future<void> toggle(String propertyId) async {
    if (ref.read(sessionProvider) == null) throw const SignedOut();
    final isFavorite = !state.contains(propertyId);
    // Optimistic update. Rolled back below if the request fails.
    _setFavorite(propertyId, isFavorite: isFavorite);
    final repository = ref.read(visitorRepositoryProvider);
    try {
      await (isFavorite ? repository.saveHome(propertyId) : repository.forgetHome(propertyId));
      ref.invalidate(savedHomesProvider);
    } on Exception catch (error) {
      if (ref.mounted) _setFavorite(propertyId, isFavorite: !isFavorite);
      if (error is SignedOut) rethrow;
    }
  }

  void _setFavorite(String propertyId, {required bool isFavorite}) {
    state = isFavorite ? {...state, propertyId} : ({...state}..remove(propertyId));
  }
}

final favoritesProvider = NotifierProvider<FavoritesNotifier, Set<String>>(FavoritesNotifier.new);

/// Full details of the saved homes, always refetched so price and status are current.
final savedHomesProvider = FutureProvider.autoDispose<SavedHomes>((ref) {
  ref.watch(sessionProvider.select((session) => session?.userId));
  return ref.watch(visitorRepositoryProvider).savedHomes();
});
