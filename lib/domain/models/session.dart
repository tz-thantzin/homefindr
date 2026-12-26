import 'package:freezed_annotation/freezed_annotation.dart';

part 'session.freezed.dart';
part 'session.g.dart';

/// Proof that somebody signed in. The access token lasts an hour, and the other one renews it.
@freezed
abstract class Session with _$Session {
  const Session._();

  const factory Session({
    required String accessToken,
    required String refreshToken,

    /// Seconds since 1970, as the API writes it.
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

  /// A request takes a moment, so a token that is about to run out counts as spent.
  static const Duration _spare = Duration(minutes: 1);

  bool isSpent(DateTime now) =>
      !now.add(_spare).isBefore(DateTime.fromMillisecondsSinceEpoch(expiresAt * 1000));
}

/// Why a request to sign in was turned away. The names are those of the translations.
enum SignInProblem {
  email,
  often,

  /// A code that is mistyped, used or out of date.
  wrong,
  failed,
}

class SignInRefused implements Exception {
  const SignInRefused(this.problem);

  final SignInProblem problem;

  @override
  String toString() => 'SignInRefused(${problem.name})';
}

/// Nobody is signed in, or the session ended somewhere else.
class SignedOut implements Exception {
  const SignedOut();
}
