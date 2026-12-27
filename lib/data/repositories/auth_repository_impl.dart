import '../../core/network/api_client.dart';
import '../../core/network/api_exception.dart';
import '../../domain/models/session.dart';
import '../../domain/repositories/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  const AuthRepositoryImpl(this._client);

  static const String _path = 'auth/v1';

  /// Languages we have email templates for.
  static const Set<String> _emailLanguages = {'en', 'th', 'my', 'ja'};

  final ApiClient _client;

  @override
  Future<void> sendCode(String email, {required String languageCode}) async {
    try {
      await _client.send(
        'POST',
        '$_path/otp',
        body: {
          'email': email,
          'data': {'locale': _emailLanguages.contains(languageCode) ? languageCode : 'en'},
          'create_user': true,
        },
      );
    } on ApiException catch (error) {
      throw SignInRefused(switch (error.statusCode) {
        429 => SignInProblem.often,
        400 || 422 => SignInProblem.email,
        _ => SignInProblem.failed,
      });
    }
  }

  @override
  Future<Session> tradeCode(String email, String code) async {
    try {
      return _sessionIn(
        await _client.send(
          'POST',
          '$_path/verify',
          body: {'type': 'email', 'email': email, 'token': code},
        ),
      );
    } on ApiException catch (error) {
      throw SignInRefused(switch (error) {
        ApiException(statusCode: 429) => SignInProblem.often,
        ApiException(isRefusal: true) => SignInProblem.wrong,
        _ => SignInProblem.failed,
      });
    }
  }

  @override
  Future<Session?> renew(Session session) async {
    try {
      return _sessionIn(
        await _client.send(
          'POST',
          '$_path/token',
          query: {'grant_type': 'refresh_token'},
          body: {'refresh_token': session.refreshToken},
        ),
      );
    } on ApiException catch (error) {
      if (error.isRefusal) return null;
      rethrow;
    }
  }

  @override
  Future<void> end(Session session) =>
      _client.send('POST', '$_path/logout', query: {'scope': 'local'}, token: session.accessToken);

  static Session _sessionIn(Object? answer) {
    final json = answer! as Json;
    final user = json['user'] as Json;
    return Session(
      accessToken: json['access_token'] as String,
      refreshToken: json['refresh_token'] as String,
      expiresAt: json['expires_at'] as int,
      userId: user['id'] as String,
      email: user['email'] as String? ?? '',
    );
  }
}
