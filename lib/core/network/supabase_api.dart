import 'api_client.dart';

export 'api_client.dart' show Json;

/// Row access through Supabase's REST API (PostgREST).
class SupabaseApi {
  const SupabaseApi(this._client, {this.readToken});

  final ApiClient _client;

  /// Supplies the access token of the signed-in user. When null, requests go out anonymously and
  /// row level security applies either way.
  final Future<String> Function()? readToken;

  /// `GET /rest/v1/{table}`. Filters use PostgREST operators, e.g. `eq.bangkok`.
  Future<List<Json>> select(String table, {required Map<String, String> query}) =>
      _rows('GET', table, query: query);

  /// `POST /rest/v1/rpc/{function}`, for functions that return rows.
  Future<List<Json>> call(
    String function, {
    required Json arguments,
    Map<String, String> query = const {},
  }) => _rows('POST', 'rpc/$function', query: query, body: arguments);

  /// Inserts a row without reading it back, for tables the user can write to but not select from.
  Future<void> add(String table, Json row) =>
      _send('POST', table, headers: {'prefer': 'return=minimal'}, body: row);

  Future<void> update(String table, Json change, {required Map<String, String> where}) =>
      _send('PATCH', table, query: where, headers: {'prefer': 'return=minimal'}, body: change);

  Future<void> delete(String table, {required Map<String, String> where}) =>
      _send('DELETE', table, query: where, headers: {'prefer': 'return=minimal'});

  Future<List<Json>> _rows(
    String method,
    String path, {
    Map<String, String> query = const {},
    Object? body,
  }) async {
    final rows = await _send(method, path, query: query, body: body);
    return (rows! as List).cast<Json>();
  }

  Future<Object?> _send(
    String method,
    String path, {
    Map<String, String> query = const {},
    Map<String, String> headers = const {},
    Object? body,
  }) async => _client.send(
    method,
    'rest/v1/$path',
    query: query,
    headers: headers,
    body: body,
    token: await readToken?.call(),
  );
}
