/// A request that never completed, or came back with an error status.
class ApiException implements Exception {
  const ApiException(this.path, {this.statusCode, this.code, this.message});

  /// Postgres unique violation.
  static const String duplicate = '23505';

  /// Raised by our own database functions when a limit is hit, e.g. 30 saved searches.
  static const String conflict = 'PT409';

  final String path;

  /// Null if we never got a response.
  final int? statusCode;

  /// Postgres error code, if there was one.
  final String? code;
  final String? message;

  /// A client error that won't go away on retry. Timeouts (408) and rate limits (429) don't count.
  bool get isRefusal => switch (statusCode) {
    final status? => status >= 400 && status < 500 && status != 408 && status != 429,
    null => false,
  };

  @override
  String toString() => 'ApiException($path, status: $statusCode, code: $code, message: $message)';
}
