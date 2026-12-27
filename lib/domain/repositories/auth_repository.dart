import '../models/session.dart';

/// Passwordless sign-in with an emailed code.
abstract interface class AuthRepository {
  /// Creates the account if the address is new. The response doesn't reveal which.
  ///
  /// Throws [SignInRefused].
  Future<void> sendCode(String email, {required String languageCode});

  /// Throws [SignInRefused].
  Future<Session> tradeCode(String email, String code);

  /// Returns null if the session is over. Temporary failures are thrown instead.
  Future<Session?> renew(Session session);

  Future<void> end(Session session);
}
