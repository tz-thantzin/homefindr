import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/models/session.dart';
import 'api_providers.dart';
import 'storage_provider.dart';

/// Who is signed in on this device. Null for a stranger.
class SessionNotifier extends Notifier<Session?> {
  static const String _key = 'session';

  Future<Session>? _renewal;

  @override
  Session? build() => _read();

  Session? _read() {
    final text = ref.read(storageProvider).getString(_key);
    if (text == null) return null;
    try {
      return Session.fromJson(jsonDecode(text) as Map<String, dynamic>);
    } on Object {
      // Written by an older version. Signing in again puts it right.
      return null;
    }
  }

  Future<void> _keep(Session? session) async {
    state = session;
    final storage = ref.read(storageProvider);
    if (session == null) {
      await storage.remove(_key);
    } else {
      await storage.setString(_key, jsonEncode(session.toJson()));
    }
  }

  Future<void> signIn({required String email, required String code}) async {
    await _keep(await ref.read(authRepositoryProvider).tradeCode(email, code));
  }

  Future<void> signOut() async {
    final ended = state;
    await _keep(null);
    if (ended == null) return;
    try {
      await ref.read(authRepositoryProvider).end(ended);
    } on Exception {
      // This device has forgotten it either way, and it runs out by itself.
    }
  }

  /// A token that still works for the next request. Throws [SignedOut] when there is none.
  Future<String> freshToken() async {
    final session = state;
    if (session == null) throw const SignedOut();
    if (!session.isSpent(DateTime.now())) return session.accessToken;
    // Each renewal spends the last one, so requests made together share it.
    final renewed = await (_renewal ??= _renew().whenComplete(() => _renewal = null));
    return renewed.accessToken;
  }

  Future<Session> _renew() async {
    // Another tab may have renewed it already.
    await ref.read(storageProvider).reload();
    final stored = _read();
    final renewed = stored == null || !stored.isSpent(DateTime.now())
        ? stored
        : await ref.read(authRepositoryProvider).renew(stored);
    await _keep(renewed);
    if (renewed == null) throw const SignedOut();
    return renewed;
  }
}

final sessionProvider = NotifierProvider<SessionNotifier, Session?>(SessionNotifier.new);
