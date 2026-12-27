import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/models/session.dart';
import 'api_providers.dart';
import 'storage_provider.dart';

/// The signed-in session, or null.
class SessionNotifier extends Notifier<Session?> {
  static const String _storageKey = 'session';

  Future<Session>? _pendingRenewal;

  @override
  Session? build() => _read();

  Session? _read() {
    final text = ref.read(storageProvider).getString(_storageKey);
    if (text == null) return null;
    try {
      return Session.fromJson(jsonDecode(text) as Map<String, dynamic>);
    } on Object {
      // Saved by an older version. The user just signs in again.
      return null;
    }
  }

  Future<void> _save(Session? session) async {
    state = session;
    final storage = ref.read(storageProvider);
    if (session == null) {
      await storage.remove(_storageKey);
    } else {
      await storage.setString(_storageKey, jsonEncode(session.toJson()));
    }
  }

  Future<void> signIn({required String email, required String code}) async {
    await _save(await ref.read(authRepositoryProvider).tradeCode(email, code));
  }

  Future<void> signOut() async {
    final session = state;
    await _save(null);
    if (session == null) return;
    try {
      await ref.read(authRepositoryProvider).end(session);
    } on Exception {
      // Already signed out locally, and the token expires on its own.
    }
  }

  /// Returns a valid access token, renewing it if needed. Throws [SignedOut] if there's no session.
  Future<String> freshToken() async {
    final session = state;
    if (session == null) throw const SignedOut();
    if (!session.isSpent(DateTime.now())) return session.accessToken;
    // Refresh tokens are single use, so concurrent requests have to share one renewal.
    final renewed = await (_pendingRenewal ??= _renew().whenComplete(() => _pendingRenewal = null));
    return renewed.accessToken;
  }

  Future<Session> _renew() async {
    // Another tab may have renewed it already.
    await ref.read(storageProvider).reload();
    final stored = _read();
    final renewed = stored == null || !stored.isSpent(DateTime.now())
        ? stored
        : await ref.read(authRepositoryProvider).renew(stored);
    await _save(renewed);
    if (renewed == null) throw const SignedOut();
    return renewed;
  }
}

final sessionProvider = NotifierProvider<SessionNotifier, Session?>(SessionNotifier.new);
