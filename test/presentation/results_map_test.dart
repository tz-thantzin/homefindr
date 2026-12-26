import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:homefindr/core/constants/constant_colors.dart';
import 'package:homefindr/core/utils/geo.dart';
import 'package:homefindr/domain/models/place.dart';
import 'package:homefindr/presentation/widgets/map/map_camera.dart';
import 'package:homefindr/presentation/widgets/map/street_style.dart';
import 'package:homefindr/presentation/widgets/property/property_card.dart';

import '../support/fake_api.dart';
import '../support/fake_streets.dart';
import '../support/pump_app.dart';

void main() {
  setUpAll(loadAppFonts);
  final desktop = screens['desktop']!;

  group('the camera', () {
    const GeoPoint asok = (lat: 13.737, lon: 100.56);

    test('goes no closer than a street for one building', () {
      final camera = cameraFor([asok], const Size(400, 600));
      expect(camera.zoom, 15);
      expect(camera.centre.lon, closeTo(asok.lon, 1e-9));
      // A little south of the building, because there is more room under it than above.
      expect(camera.centre.lat, lessThan(asok.lat));
      expect(camera.centre.lat, closeTo(asok.lat, 0.001));
    });

    test('goes one step back for homes twice as far apart', () {
      double zoomOver(double degrees) =>
          cameraFor([asok, (lat: asok.lat, lon: asok.lon + degrees)], const Size(400, 600)).zoom;
      expect(zoomOver(0.1) - zoomOver(0.2), closeTo(1, 1e-9));
      // The whole world is 512 wide at zoom 0, and 304 of the 400 are free for the homes.
      expect(zoomOver(360 / 512 * 304 / 1024), closeTo(10, 1e-9));
    });
  });

  group('the streets', () {
    test('take the colours of the brand', () {
      final style = streetStyle({
        'version': 8,
        'sources': <String, dynamic>{},
        'layers': [
          {'id': 'background', 'type': 'background'},
          {
            'id': 'water',
            'type': 'fill',
            'paint': {'fill-color': 'blue', 'fill-antialias': true},
          },
          {'id': 'landcover_wood', 'type': 'fill'},
          {
            'id': 'road',
            'type': 'line',
            'paint': {'line-color': 'white'},
          },
        ],
      }, const []);
      final paints = [for (final layer in style['layers'] as List) (layer as Map)['paint']];
      expect(paints.take(4), [
        {'background-color': hexOf(kMapLand)},
        {'fill-color': hexOf(kMapWater), 'fill-antialias': true},
        {'fill-color': hexOf(kMapPark)},
        {'line-color': 'white'},
      ]);
    });

    test('leave the trains on plain land when they do not load', () {
      final style = streetStyle(null, const <TrackSegment>[]);
      expect((style['layers'] as List).map((layer) => (layer as Map)['id']), [
        'background',
        'train-lines',
        'train-stops',
      ]);
    });
  });

  testWidgets('a price on the map leads to the homes of its building', (tester) async {
    final router = await pumpApp(tester, api: FakeApi(), size: desktop, location: '/rent');
    await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 300)));
    await tester.pumpAndSettle();
    final map = FakeStreets.opened.single;
    expect(map.pins.map((pin) => pin['price']), contains('฿15.5K'));
    expect(map.images, containsAll(['price ฿15.5K', 'lit ฿15.5K']));

    map.press('sky-tower');
    await tester.pumpAndSettle();
    expect(addressOf(router), '/rent?near=sky-tower');
    expect(FakeStreets.opened, hasLength(1), reason: 'a new search keeps the map');
  });

  testWidgets('a home and its price light up together', (tester) async {
    await pumpApp(tester, api: FakeApi(), size: desktop, location: '/rent');
    await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 300)));
    await tester.pumpAndSettle();
    final map = FakeStreets.opened.single;

    bool isLit() => tester
        .widgetList<AnimatedContainer>(
          find.ancestor(
            of: find.byType(PropertyCard).first,
            matching: find.byType(AnimatedContainer),
          ),
        )
        .any((frame) {
          final decoration = frame.foregroundDecoration;
          return decoration is BoxDecoration && decoration.border!.top.color == kBronze;
        });

    map.hover('sky-tower', isOver: true);
    await tester.pumpAndSettle();
    expect(isLit(), isTrue);
    expect(map.filters['price-lit'], [
      '==',
      ['get', 'id'],
      'sky-tower',
    ]);
    map.hover('sky-tower', isOver: false);
    await tester.pumpAndSettle();
    expect(isLit(), isFalse);
  });
}
