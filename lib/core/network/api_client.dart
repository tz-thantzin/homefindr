import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' as http;

import '../config/app_config.dart';
import 'api_exception.dart';

typedef Json = Map<String, dynamic>;

/// Thin HTTP client for Supabase. Every failure surfaces as an [ApiException].
class ApiClient {
  ApiClient({
    required http.Client client,
    this.baseUrl = AppConfig.supabaseUrl,
    this.publishableKey = AppConfig.supabasePublishableKey,
  }) : _client = client;

  static const Duration _timeout = Duration(seconds: 20);

  final http.Client _client;
  final String baseUrl;
  final String publishableKey;

  /// Returns the decoded JSON body, or null if the response was empty.
  Future<Object?> send(
    String method,
    String path, {
    Map<String, String> query = const {},
    Map<String, String> headers = const {},
    Object? body,
    String? token,
  }) async {
    final request =
        http.Request(
            method,
            Uri.parse('$baseUrl/$path').replace(queryParameters: query.isEmpty ? null : query),
          )
          ..headers.addAll({
            'apikey': publishableKey,
            if (token != null) 'authorization': 'Bearer $token',
            if (body != null) 'content-type': 'application/json',
            ...headers,
          });
    if (body != null) request.bodyBytes = utf8.encode(jsonEncode(body));

    final http.Response response;
    try {
      response = await _client.send(request).then(http.Response.fromStream).timeout(_timeout);
    } on TimeoutException {
      throw ApiException(path, message: 'No answer in ${_timeout.inSeconds} seconds');
    } on http.ClientException catch (error) {
      throw ApiException(path, message: error.message);
    }

    // Some responses omit the charset, and `response.body` would then fall back to Latin-1.
    final text = utf8.decode(response.bodyBytes);
    if (response.statusCode < 200 || response.statusCode > 299) {
      throw ApiException(
        path,
        statusCode: response.statusCode,
        code: _errorCodeOf(text),
        message: text,
      );
    }
    return text.isEmpty ? null : jsonDecode(text);
  }

  static String? _errorCodeOf(String text) {
    try {
      final error = jsonDecode(text);
      return error is Map ? error['code']?.toString() : null;
    } on FormatException {
      return null;
    }
  }
}
