import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:homefindr/core/network/api_client.dart';
import 'package:homefindr/core/providers/api_providers.dart';
import 'package:homefindr/core/providers/session_provider.dart';
import 'package:homefindr/core/providers/storage_provider.dart';
import 'package:homefindr/data/repositories/auth_repository_impl.dart';
import 'package:homefindr/domain/models/property_filters.dart';
import 'package:homefindr/domain/models/saved_search.dart';
import 'package:homefindr/domain/models/session.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../support/fake_api.dart';

/// The providers of a visitor whose session lasts this long. Null for a stranger.
Future<ProviderContainer> containerFor(FakeApi api, {Duration? session}) async {
  SharedPreferences.setMockInitialValues({
    if (session != null) 'session': jsonEncode(sessionJson(lasts: session)),
  });
  final container = ProviderContainer(
    retry: (_, _) => null,
    overrides: [
      httpClientProvider.overrideWithValue(api.client),
      storageProvider.overrideWithValue(await SharedPreferences.getInstance()),
    ],
  );
  addTearDown(container.dispose);
  return container;
}

void main() {
  late FakeApi api;
  setUp(() => api = FakeApi());

  group('signing in', () {
    Matcher refuses(SignInProblem problem) =>
        throwsA(isA<SignInRefused>().having((refusal) => refusal.problem, 'problem', problem));

    test('trades the code for a session and keeps it on the device', () async {
      final container = await containerFor(api);
      await container
          .read(sessionProvider.notifier)
          .signIn(email: 'me@example.com', code: FakeApi.rightCode);
      expect(container.read(sessionProvider)?.email, 'me@example.com');

      final stored = container.read(storageProvider).getString('session')!;
      expect(Session.fromJson(jsonDecode(stored) as Map<String, dynamic>).userId, 'user-1');
    });

    test('says when the code is wrong', () async {
      final container = await containerFor(api);
      await expectLater(
        container.read(sessionProvider.notifier).signIn(email: 'me@example.com', code: '000000'),
        refuses(SignInProblem.wrong),
      );
      expect(container.read(sessionProvider), isNull);
    });

    test('tells too many tries from a bad address and from a fault of ours', () async {
      for (final (status, problem) in [
        (429, SignInProblem.often),
        (422, SignInProblem.email),
        (500, SignInProblem.failed),
      ]) {
        final client = MockClient((_) async => http.Response('{}', status));
        final repository = AuthRepositoryImpl(ApiClient(client: client));
        await expectLater(
          repository.sendCode('me@example.com', languageCode: 'zh'),
          refuses(problem),
        );
      }
    });

    test('forgets the session even when the server cannot be told', () async {
      final container = await containerFor(api, session: const Duration(hours: 1));
      api.isDown = true;
      await container.read(sessionProvider.notifier).signOut();
      expect(container.read(sessionProvider), isNull);
      expect(container.read(storageProvider).containsKey('session'), isFalse);
    });
  });

  group('the token', () {
    test('is renewed once for requests that are made together', () async {
      final container = await containerFor(api, session: const Duration(seconds: 5));
      final repository = container.read(visitorRepositoryProvider);
      await Future.wait([
        repository.savedHomeIds(),
        repository.savedSearches(),
        repository.sentEnquiries('user-1'),
      ]);
      expect(api.to('token'), hasLength(1));
    });

    test('ends the session when it cannot be renewed', () async {
      SharedPreferences.setMockInitialValues({
        'session': jsonEncode(sessionJson(lasts: Duration.zero)),
      });
      final container = ProviderContainer(
        overrides: [
          httpClientProvider.overrideWithValue(
            MockClient((_) async => http.Response('{"error_code":"refresh_token_not_found"}', 400)),
          ),
          storageProvider.overrideWithValue(await SharedPreferences.getInstance()),
        ],
      );
      addTearDown(container.dispose);
      await expectLater(
        container.read(visitorRepositoryProvider).savedHomeIds(),
        throwsA(isA<SignedOut>()),
      );
      expect(container.read(sessionProvider), isNull);
    });

    test('never goes along with a public request', () async {
      final container = await containerFor(api, session: const Duration(hours: 1));
      await container.read(propertyRepositoryProvider).search(const PropertyFilters());
      expect(api.requests.single.headers, isNot(contains('authorization')));
    });

    test('is asked for before anything is sent for a stranger', () async {
      final container = await containerFor(api);
      await expectLater(
        container.read(visitorRepositoryProvider).saveHome('home-0'),
        throwsA(isA<SignedOut>()),
      );
      expect(api.requests, isEmpty);
    });
  });

  group('what a visitor keeps', () {
    test('saving a home twice is no mistake', () async {
      final container = await containerFor(api, session: const Duration(hours: 1));
      final repository = container.read(visitorRepositoryProvider);
      await repository.saveHome('home-0');
      await repository.saveHome('home-0');
      expect(await repository.savedHomeIds(), {'home-0'});
    });

    test('counts the homes that are hidden now', () async {
      api.savedHomes.addAll(['home-1', 'hidden']);
      final container = await containerFor(api, session: const Duration(hours: 1));
      final (:homes, :hidden) = await container.read(visitorRepositoryProvider).savedHomes();
      expect(homes.single.id, 'home-1');
      expect(hidden, 1);
    });

    test('a search comes back as it was saved, and thirty are enough', () async {
      final container = await containerFor(api, session: const Duration(hours: 1));
      final repository = container.read(visitorRepositoryProvider);
      const filters = PropertyFilters(
        near: 'asok',
        stops: 2,
        maxPrice: 20000,
        bedrooms: 0,
        extras: {ExtraFilter.pets: 'yes'},
      );
      expect(await repository.saveSearch(filters, emailsAlerts: true), SaveSearchResult.saved);
      final saved = (await repository.savedSearches()).single;
      expect(saved.filters, filters);
      expect(saved.emailsAlerts, isTrue);

      while (api.savedSearches.length < 30) {
        api.savedSearches.add(api.savedSearches.first);
      }
      expect(await repository.saveSearch(filters, emailsAlerts: false), SaveSearchResult.full);
    });

    test('the copy of an account holds everything', () async {
      api.savedHomes.add('home-0');
      final container = await containerFor(api, session: const Duration(hours: 1));
      final data = await container.read(visitorRepositoryProvider).accountData('user-1');
      expect(data.keys, ['profile', 'savedHomes', 'savedSearches', 'enquiries']);
      expect(jsonEncode(data), contains('Can I see it on Saturday?'));
    });
  });
}
