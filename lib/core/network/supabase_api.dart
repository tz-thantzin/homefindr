import 'api_client.dart';

export 'api_client.dart' show Json;

/// Reads and writes rows through the REST API of Supabase.
class SupabaseApi {
  const SupabaseApi(this._client, {this.readToken});

  final ApiClient _client;

  /// Who is asking. Without it every request is one of a stranger, and row level security decides
  /// what either of them gets.
  final Future<String> Function()? readToken;

  /// `GET /rest/v1/{table}`. Filters use the operators of PostgREST, such as `eq.bangkok`.
  Future<List<Json>> select(String table, {required Map<String, String> query}) =>
      _rows('GET', table, query: query);

  /// `POST /rest/v1/rpc/{function}`, for the functions that search.
  Future<List<Json>> call(
    String function, {
    required Json arguments,
    Map<String, String> query = const {},
  }) => _rows('POST', 'rpc/$function', query: query, body: arguments);

  /// The same for a function that returns one value, or nothing.
  Future<Object?> run(String function, {required Json arguments}) =>
      _send('POST', 'rpc/$function', body: arguments);

  /// Returns the new row, or only the columns of [returning].
  Future<Json> insert(String table, Json row, {String returning = '*'}) async {
    final rows = await _rows(
      'POST',
      table,
      query: {'select': returning},
      headers: {'prefer': 'return=representation'},
      body: row,
    );
    return rows.single;
  }

  /// For rows that can be added, but not read back.
  Future<void> add(String table, Json row, {bool replaces = false}) => _send(
    'POST',
    table,
    headers: {'prefer': 'return=minimal${replaces ? ',resolution=merge-duplicates' : ''}'},
    body: row,
  );

  Future<void> update(String table, Json change, {required Map<String, String> where}) =>
      _send('PATCH', table, query: where, headers: {'prefer': 'return=minimal'}, body: change);

  Future<void> delete(String table, {required Map<String, String> where}) =>
      _send('DELETE', table, query: where, headers: {'prefer': 'return=minimal'});

  Future<List<Json>> _rows(
    String method,
    String path, {
    Map<String, String> query = const {},
    Map<String, String> headers = const {},
    Object? body,
  }) async {
    final answer = await _send(method, path, query: query, headers: headers, body: body);
    return (answer! as List).cast<Json>();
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
