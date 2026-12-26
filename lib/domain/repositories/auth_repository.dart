import '../models/session.dart';

/// Signing in with a code from an email. There are no passwords.
abstract interface class AuthRepository {
  /// A new address gets an account, so the answer is the same for both.
  /// Throws a [SignInRefused].
  Future<void> sendCode(String email, {required String languageCode});

  /// Throws a [SignInRefused].
  Future<Session> tradeCode(String email, String code);

  /// Null when the session is over. Any other trouble may pass, so it is thrown.
  Future<Session?> renew(Session session);

  Future<void> end(Session session);
}
