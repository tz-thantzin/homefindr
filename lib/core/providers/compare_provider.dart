import 'dart:async';
import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/models/compared_home.dart';
import 'storage_provider.dart';

/// Three columns is as many as the table can fit.
const int kMostCompared = 3;

/// Homes picked for comparison. Stored on the device, not in the account.
class ComparedHomesNotifier extends Notifier<List<ComparedHome>> {
  static const String _storageKey = 'compared-homes';

  @override
  List<ComparedHome> build() {
    try {
      final stored = jsonDecode(ref.read(storageProvider).getString(_storageKey) ?? '[]') as List;
      return stored.map(ComparedHome.tryParse).nonNulls.take(kMostCompared).toList();
    } on Object {
      // Saved by an older version in a format we no longer read. Start over.
      return const [];
    }
  }

  void toggle(ComparedHome home) {
    if (state.any((other) => other.slug == home.slug)) {
      remove(home.slug);
    } else if (state.length < kMostCompared) {
      _save([...state, home]);
    }
  }

  void remove(String slug) => _save([
    for (final home in state)
      if (home.slug != slug) home,
  ]);

  void clear() => _save(const []);

  void _save(List<ComparedHome> homes) {
    state = homes;
    unawaited(ref.read(storageProvider).setString(_storageKey, jsonEncode(homes)));
  }
}

final comparedHomesProvider = NotifierProvider<ComparedHomesNotifier, List<ComparedHome>>(
  ComparedHomesNotifier.new,
);
