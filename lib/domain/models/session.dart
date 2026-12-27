import 'package:freezed_annotation/freezed_annotation.dart';

part 'session.freezed.dart';
part 'session.g.dart';

/// Auth tokens of the signed-in user. The access token lasts an hour, then gets renewed.
@freezed
abstract class Session with _$Session {
  const Session._();

  const factory Session({
    required String accessToken,
    required String refreshToken,

    /// Unix time in seconds.
    required int expiresAt,
    required String userId,
    required String email,
  }) = _Session;

  factory Session.fromJson(Map<String, dynamic> json) => _$SessionFromJson(json);

  Map<String, Object> toJson() => {
    'access_token': accessToken,
    'refresh_token': refreshToken,
    'expires_at': expiresAt,
    'user_id': userId,
    'email': email,
  };

  /// Treat tokens as expired a little early, so they don't run out mid-request.
  static const Duration _expiryLeeway = Duration(minutes: 1);

  bool isSpent(DateTime now) =>
      !now.add(_expiryLeeway).isBefore(DateTime.fromMillisecondsSinceEpoch(expiresAt * 1000));
}

/// Why sign-in failed. Case names match the translation keys.
enum SignInProblem {
  email,
  often,

  /// Mistyped, already used or expired code.
  wrong,
  failed,
}

class SignInRefused implements Exception {
  const SignInRefused(this.problem);

  final SignInProblem problem;

  @override
  String toString() => 'SignInRefused(${problem.name})';
}

/// Nobody is signed in, or the session was ended elsewhere.
class SignedOut implements Exception {
  const SignedOut();
}
