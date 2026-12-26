/// The API could not be reached, or it answered with an error.
class ApiException implements Exception {
  const ApiException(this.path, {this.statusCode, this.code, this.message});

  /// The row is there already.
  static const String duplicate = '23505';

  /// Something else still points at the row.
  static const String inUse = '23503';

  /// A limit that Next Key sets itself, such as thirty saved searches.
  static const String conflict = 'PT409';

  final String path;

  /// Null when no answer arrived at all.
  final int? statusCode;

  /// What the database calls the error, where it named one.
  final String? code;
  final String? message;

  /// Asking again in the same way brings the same answer.
  bool get isRefusal => switch (statusCode) {
    final status? => status >= 400 && status < 500 && status != 408 && status != 429,
    null => false,
  };

  @override
  String toString() => 'ApiException($path, status: $statusCode, code: $code, message: $message)';
}
