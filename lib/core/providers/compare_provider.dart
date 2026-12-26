import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/models/compared_home.dart';
import 'storage_provider.dart';

/// More than three do not fit beside each other.
const int kMostCompared = 3;

/// The homes that a visitor ticked to compare. The device remembers them, not the account.
class ComparedHomesNotifier extends Notifier<List<ComparedHome>> {
  static const String _key = 'compared-homes';

  @override
  List<ComparedHome> build() {
    try {
      final stored = jsonDecode(ref.read(storageProvider).getString(_key) ?? '[]') as List;
      return stored.map(ComparedHome.tryParse).nonNulls.take(kMostCompared).toList();
    } on Object {
      // Written by an older version. The visitor can choose the homes again.
      return const [];
    }
  }

  void toggle(ComparedHome home) {
    if (state.any((other) => other.slug == home.slug)) {
      remove(home.slug);
    } else if (state.length < kMostCompared) {
      _keep([...state, home]);
    }
  }

  void remove(String slug) => _keep([
    for (final home in state)
      if (home.slug != slug) home,
  ]);

  void clear() => _keep(const []);

  void _keep(List<ComparedHome> homes) {
    state = homes;
    ref.read(storageProvider).setString(_key, jsonEncode(homes));
  }
}

final comparedHomesProvider = NotifierProvider<ComparedHomesNotifier, List<ComparedHome>>(
  ComparedHomesNotifier.new,
);
