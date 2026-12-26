import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

/// Answers like the REST API of Supabase, with one small city, and remembers what it was asked.
class FakeApi {
  FakeApi({this.homes = 3, this.isDown = false});

  /// The only code that signs anyone in, and the token that comes with it.
  static const String rightCode = '123456';
  static const String token = 'access-token';

  /// How many homes a search finds in all.
  int homes;

  /// How far someone has to ride before a search finds any home.
  int stopsAway = 0;

  /// Every request fails while this is true.
  bool isDown;

  /// Writing fails while this is true, and reading still works.
  bool refusesWrites = false;

  /// What the person who is signed in keeps.
  final List<String> savedHomes = [];
  final List<Map<String, Object?>> savedSearches = [];

  final List<http.Request> requests = [];

  late final http.Client client = MockClient((request) async {
    requests.add(request);
    if (isDown) return http.Response('{"message":"down"}', 503);
    if (request.url.path.startsWith('/auth/')) return _authenticate(request);
    if (_private.contains(request.url.pathSegments.last)) return _keep(request);
    return _json(_answer(request));
  });

  static const Set<String> _private = {'saved_listings', 'saved_searches', 'enquiries', 'profiles'};

  static http.Response _json(Object? body, [int status = 200]) =>
      http.Response.bytes(body == null ? const [] : utf8.encode(jsonEncode(body)), status);

  http.Response _authenticate(http.Request request) {
    final body = request.body.isEmpty ? const <String, dynamic>{} : jsonDecode(request.body) as Map;
    switch (request.url.pathSegments.last) {
      case 'otp':
        return _json(const <String, Object>{});
      case 'verify' when body['token'] != rightCode:
        return _json({'code': 403, 'error_code': 'otp_expired'}, 403);
      case 'verify' || 'token':
        return _json(authJson(email: body['email'] as String? ?? 'visitor@example.com'));
      default:
        return _json(null, 204);
    }
  }

  /// The rows that belong to one person. Row level security shows them to nobody else.
  http.Response _keep(http.Request request) {
    if (request.headers['authorization'] != 'Bearer $token') {
      return _json({'code': '42501', 'message': 'permission denied'}, 401);
    }
    final isRead = request.method == 'GET';
    if (refusesWrites && !isRead) return _json({'message': 'down'}, 500);
    final query = request.url.queryParameters;
    final body = request.body.isEmpty ? null : jsonDecode(request.body) as Map<String, dynamic>;
    switch ((request.method, request.url.pathSegments.last)) {
      case ('GET', 'saved_listings'):
        return _json([
          for (final id in savedHomes)
            {
              'listing_id': id,
              'saved_at': '2026-12-01T00:00:00Z',
              'listing': id == 'hidden' ? null : propertyJson(index: int.parse(id.split('-').last)),
            },
        ]);
      case ('POST', 'saved_listings'):
        final id = body!['listing_id'] as String;
        if (savedHomes.contains(id)) return _json({'code': '23505'}, 409);
        savedHomes.insert(0, id);
      case ('DELETE', 'saved_listings'):
        savedHomes.remove(query['listing_id']!.substring(3));
      case ('GET', 'saved_searches'):
        return _json(savedSearches);
      case ('POST', 'saved_searches'):
        if (savedSearches.length >= 30) return _json({'code': 'PT409'}, 409);
        savedSearches.insert(0, {'id': 'search-${savedSearches.length}', ...body!});
      case ('PATCH', 'saved_searches'):
        savedSearches.singleWhere((row) => 'eq.${row['id']}' == query['id']).addAll(body!);
      case ('DELETE', 'saved_searches'):
        savedSearches.removeWhere((row) => 'eq.${row['id']}' == query['id']);
      case ('GET', 'enquiries'):
        return _json([
          {
            'id': 'enquiry-1',
            'message': 'Can I see it on Saturday?',
            'created_at': '2026-12-02T03:04:05Z',
            'listing': {
              'slug': 'home-0-rent',
              'building': {'name_en': 'Sky Garden', 'name_th': ''},
            },
            'project': null,
          },
        ]);
      case ('GET', 'profiles'):
        return _json([
          {'preferred_locale': 'en', 'created_at': '2026-12-01T00:00:00Z'},
        ]);
      default:
        throw StateError('No answer for ${request.method} ${request.url}');
    }
    return _json(null, request.method == 'POST' ? 201 : 204);
  }

  Iterable<http.Request> to(String path) =>
      requests.where((request) => request.url.path.endsWith('/$path'));

  bool _isWithinReach(Map<String, dynamic> search) =>
      ((search['filters'] as Map)['stops'] as int? ?? 0) >= stopsAway;

  Object _answer(http.Request request) {
    final query = request.url.queryParameters;
    switch (request.url.pathSegments.last) {
      case 'cities':
        return [cityJson(), cityJson(id: 'yangon', name: 'Yangon', country: 'mm', currency: 'MMK')];
      case 'transit_lines':
        return query['city_id'] == 'eq.bangkok' ? [lineJson()] : <Object>[];
      case 'station_links':
        return [
          for (var stop = 1; stop < _stops.length; stop++) ...[
            {'from_id': _stops[stop - 1].id, 'to_id': _stops[stop].id, 'stops': 1},
            {'from_id': _stops[stop].id, 'to_id': _stops[stop - 1].id, 'stops': 1},
          ],
        ];
      case 'buildings':
        if (query['id'] case final id? when id != 'eq.sky-tower') return <Object>[];
        if (query.containsKey('id')) return [buildingJson()];
        return [buildingJson(), buildingJson(id: 'river-court', name: 'River Court')];
      case 'shopping_centers':
        return [
          {'id': 'terminal', 'name_en': 'Terminal', 'name_th': 'เทอร์มินอล'},
        ];
      case 'search_homes':
        final body = jsonDecode(request.body) as Map<String, dynamic>;
        final after = body['after_id'] as String?;
        final start = after == null ? 0 : int.parse(after.split('-').last) + 1;
        final deal = (body['filters'] as Map)['deal'] as String;
        if (!_isWithinReach(body)) return <Object>[];
        // The dearest first is the same few homes the other way round.
        if (query['order']!.startsWith('price.desc')) {
          return [for (var index = homes - 1; index >= 0; index--) propertyJson(index: index)];
        }
        return [
          for (
            var index = start;
            index < homes && index < start + (body['page_size'] as int);
            index++
          )
            propertyJson(index: index, deal: deal),
        ];
      case 'search_buildings':
        return homes == 0 || !_isWithinReach(jsonDecode(request.body) as Map<String, dynamic>)
            ? <Object>[]
            : [
                {'building_id': 'sky-tower', 'homes': homes, 'lowest_price': 15500},
              ];
      case 'listings':
        final slug = query['slug'];
        if (slug == 'eq.missing') return <Object>[];
        if (slug != null && slug.startsWith('in.')) {
          return [
            for (final (index, slug) in slug.substring(4, slug.length - 1).split(',').indexed)
              propertyJson(index: int.parse(slug.split('-')[1]))..['price'] = 15500 + index * 1000,
          ];
        }
        if (slug != null) {
          return [propertyJson(withAgent: true, deal: slug.contains('sale') ? 'sale' : 'rent')];
        }
        if (query.containsKey('building_id')) {
          return [
            for (var index = 0; index < homes; index++)
              propertyJson(index: index)..['floor'] = index == 0 ? null : 7 + index,
          ];
        }
        return <Object>[];
      case 'projects':
        return [projectJson()];
      case 'positron':
        return {
          'version': 8,
          'sources': <String, Object>{},
          'layers': [
            {'id': 'water', 'type': 'fill'},
          ],
        };
      case 'site_settings':
        return [
          {
            'phone': null,
            'hidden_sections': <String>[],
            'is_preview': true,
            'notice': {'en': 'We are closed on New Year\'s Day.'},
            'is_notice_shown': true,
            'notice_url': '/pages/terms',
          },
        ];
      case 'site_pages':
        return [
          for (final (id, title) in [('privacy', 'Privacy policy'), ('terms', 'Terms of use')])
            if (query['id'] == null || query['id'] == 'eq.$id')
              {
                'id': id,
                'title': {'en': title},
                if (query.containsKey('id')) ...{
                  'body': {'en': '## Who we are\n\nWe are **Next Key**.\n- One\n- Two'},
                  'is_draft': true,
                  'updated_at': '2026-12-24T05:00:00Z',
                },
              },
        ];
      default:
        throw StateError('No answer for ${request.url}');
    }
  }
}

Map<String, Object?> authJson({
  String email = 'visitor@example.com',
  Duration lasts = const Duration(hours: 1),
}) => {
  'access_token': FakeApi.token,
  'refresh_token': 'refresh-token',
  'expires_at': DateTime.now().add(lasts).millisecondsSinceEpoch ~/ 1000,
  'user': {'id': 'user-1', 'email': email},
};

/// What the app keeps on the device once somebody has signed in.
Map<String, Object> sessionJson({Duration lasts = const Duration(hours: 1)}) => {
  'access_token': FakeApi.token,
  'refresh_token': 'refresh-token',
  'expires_at': DateTime.now().add(lasts).millisecondsSinceEpoch ~/ 1000,
  'user_id': 'user-1',
  'email': 'visitor@example.com',
};

Map<String, Object?> cityJson({
  String id = 'bangkok',
  String name = 'Bangkok',
  String country = 'th',
  String currency = 'THB',
}) => {
  'id': id,
  'country': country,
  'currency': currency,
  'name_en': name,
  'name_th': '',
  'name_my': '',
  'name_ja': '',
  'lat': 13.75,
  'lon': 100.5,
  'is_open': true,
};

Map<String, Object?> stationJson(
  String id,
  String name, {
  double lat = 13.737,
  double lon = 100.56,
}) => {'id': id, 'name_en': name, 'name_th': '', 'lat': lat, 'lon': lon};

/// One line that runs across the city from north west to south east.
const List<({String id, String name, double lat, double lon})> _stops = [
  (id: 'mo-chit', name: 'Mo Chit', lat: 13.8025, lon: 100.4538),
  (id: 'ari', name: 'Ari', lat: 13.7797, lon: 100.5446),
  (id: 'phaya-thai', name: 'Phaya Thai', lat: 13.7569, lon: 100.5338),
  (id: 'nana', name: 'Nana', lat: 13.7405, lon: 100.555),
  (id: 'asok', name: 'Asok', lat: 13.737, lon: 100.56),
  (id: 'thong-lo', name: 'Thong Lo', lat: 13.7243, lon: 100.5784),
  (id: 'on-nut', name: 'On Nut', lat: 13.7056, lon: 100.6009),
  (id: 'bearing', name: 'Bearing', lat: 13.6612, lon: 100.7018),
];

Map<String, Object?> lineJson() => {
  'id': 'sukhumvit',
  'name_en': 'BTS Sukhumvit line',
  'name_th': 'สายสุขุมวิท',
  'colour': '#65B724',
  'stops': [
    for (final (:id, :name, :lat, :lon) in _stops)
      {'station': stationJson(id, name, lat: lat, lon: lon)},
  ],
};

Map<String, Object?> buildingJson({
  String id = 'sky-tower',
  String name = 'Sky Garden Lakeside Asok, Phase 2, Building B',
}) => {
  'id': id,
  'name_en': name,
  'name_th': 'สกาย',
  'city_id': 'bangkok',
  'station_id': 'asok',
  'lat': 13.738,
  'lon': 100.561,
  'metres_to_station': 210,
  'floors': 23,
  'units_per_floor': 8,
  'built_in': 2018,
  'facilities': ['pool', 'gym'],
  'crown': 'steps',
  'glazing': 'ribbon',
  'metres_to_shopping_center': 480,
  'area': {'id': 'watthana', 'name_en': 'Watthana', 'name_th': 'วัฒนา'},
  'center': {'id': 'terminal', 'name_en': 'Terminal', 'name_th': 'เทอร์มินอล'},
  'station': stationJson('asok', 'Asok'),
};

Map<String, Object?> propertyJson({
  int index = 0,
  String deal = 'rent',
  String status = 'published',
  Duration age = const Duration(days: 1, hours: 1),
  bool withAgent = false,
}) {
  final isRent = deal == 'rent';
  return {
    'id': 'home-$index',
    'slug': 'home-$index-$deal',
    'deal': deal,
    'status': status,
    'confirmed_at': DateTime.now().toUtc().subtract(age).toIso8601String(),
    'price': isRent ? 15500 : 6900000,
    'bedrooms': 1,
    'bathrooms': 1,
    'size_sqm': 36,
    'furnishing': 'furnished',
    'pets_allowed': false,
    'floor': 7,
    'facing': 'nw',
    'quota': isRent ? null : 'foreign',
    'advance_months': isRent ? 1 : null,
    'deposit_months': isRent ? 2 : null,
    'agent_fee': isRent ? 0 : null,
    'minimum_lease_months': isRent ? 6 : null,
    'booking_deposit': isRent ? null : 50000,
    'down_payment_percent': null,
    'photos': [
      for (final name in ['sofa', 'kitchen', 'bedroom'])
        {
          'path': '/samples/$name-$index.webp',
          'alt_en': 'The $name',
          'alt_th': '',
          'placeholder_colour': '#736a63',
        },
    ],
    'building': buildingJson(),
    'contact': {'shown_line': 'nextkey-sample'},
    if (withAgent)
      'agent': {
        'name': 'Fahsai',
        'languages': ['th', 'en'],
        'verified_at': '2026-01-01T00:00:00Z',
        'agency': {'name': 'Nine Doors'},
      },
  };
}

Map<String, Object?> projectJson() => {
  'id': 'project-1',
  'slug': 'suan-fah',
  'name_en': 'Suan Fah Residence',
  'name_th': '',
  'kind': 'condo',
  'city_id': 'bangkok',
  'lat': 13.74,
  'lon': 100.56,
  'price_from': 3000000,
  'sells_to_foreigners': true,
  'is_ready': false,
  'confirmed_at': DateTime.now().toUtc().toIso8601String(),
  'about': {'en': 'Quiet homes beside a park.'},
  'facilities': ['pool'],
  'developer': 'Fah Homes',
  'bedrooms_from': 0,
  'bedrooms_to': 2,
  'size_from': 26,
  'size_to': 58.5,
  'homes': 320,
  'floors': 30,
  'ready_on': '2099-05-01',
  'booking_fee': 20000,
  'down_payment_percent': 15,
  'installment_percent': 25,
  'installment_months': 24,
  'installment_interest': 0,
  'area': {'id': 'watthana', 'name_en': 'Watthana', 'name_th': 'วัฒนา'},
  'photos': <Object>[],
};
