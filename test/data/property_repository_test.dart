import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:homefindr/core/config/app_config.dart';
import 'package:homefindr/core/network/api_client.dart';
import 'package:homefindr/core/network/api_exception.dart';
import 'package:homefindr/core/network/supabase_api.dart';
import 'package:homefindr/data/repositories/property_repository_impl.dart';
import 'package:homefindr/domain/models/property_filters.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

import '../support/fake_api.dart';

void main() {
  late FakeApi server;
  late PropertyRepositoryImpl repository;

  setUp(() {
    server = FakeApi(homes: 25);
    repository = PropertyRepositoryImpl(SupabaseApi(ApiClient(client: server.client)));
  });

  test('sends the publishable key and nothing else that is secret', () async {
    await repository.search(const PropertyFilters());
    final request = server.requests.single;
    expect(request.headers['apikey'], AppConfig.supabasePublishableKey);
    expect(request.headers['apikey'], startsWith('sb_publishable_'));
    expect(
      request.headers.keys.map((name) => name.toLowerCase()),
      isNot(contains('authorization')),
    );
  });

  test('gets one page after another without a gap', () async {
    final first = await repository.search(const PropertyFilters());
    expect(first.properties, hasLength(20));
    expect(first.hasMore, isTrue);

    final second = await repository.search(const PropertyFilters(), after: first.properties.last);
    expect(second.properties.map((home) => home.id), [
      'home-20',
      'home-21',
      'home-22',
      'home-23',
      'home-24',
    ]);
    expect(second.hasMore, isFalse);
  });

  test('keeps the microseconds of the last home in the cursor', () async {
    const moment = '2026-12-20T10:11:12.123456Z';
    final client = MockClient((request) async {
      server.requests.add(request);
      final rows = [propertyJson()..['confirmed_at'] = moment];
      return http.Response.bytes(utf8.encode(jsonEncode(rows)), 200);
    });
    final repository = PropertyRepositoryImpl(SupabaseApi(ApiClient(client: client)));
    final page = await repository.search(const PropertyFilters());
    await repository.search(const PropertyFilters(), after: page.properties.single);
    expect((jsonDecode(server.requests.last.body) as Map)['after_value'], moment);
  });

  test('has no home for an unknown address', () async {
    expect(await repository.findBySlug('missing'), isNull);
  });

  test('asks nothing when there is no home to compare', () async {
    expect(await repository.findBySlugs(const []), isEmpty);
    expect(server.requests, isEmpty);
  });

  test('says which request failed', () async {
    server.isDown = true;
    await expectLater(
      repository.search(const PropertyFilters()),
      throwsA(isA<ApiException>().having((error) => error.statusCode, 'statusCode', 503)),
    );
  });

  test('turns a lost connection into the same kind of error', () async {
    final api = SupabaseApi(
      ApiClient(client: MockClient((_) => throw http.ClientException('offline'))),
    );
    await expectLater(api.select('cities', query: const {}), throwsA(isA<ApiException>()));
  });
}
