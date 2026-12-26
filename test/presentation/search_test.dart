import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:homefindr/presentation/widgets/common/glide.dart';
import 'package:homefindr/presentation/widgets/map/results_map.dart';
import 'package:homefindr/presentation/widgets/property/property_card.dart';

import '../support/fake_api.dart';
import '../support/pump_app.dart';

void main() {
  setUpAll(loadAppFonts);
  final desktop = screens['desktop']!;
  final phone = screens['phone']!;

  testWidgets('a filter changes the address and the search', (tester) async {
    final api = FakeApi();
    final router = await pumpApp(tester, api: api, size: desktop, location: '/rent');

    await tester.tap(find.text('Bedrooms'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('2 bedrooms'));
    await tester.pumpAndSettle();

    expect(addressOf(router), '/rent?beds=2');
    expect(api.to('search_homes').last.body, contains('"bedrooms":2'));
  });

  testWidgets('the other deal keeps the place and drops the budget', (tester) async {
    final router = await pumpApp(
      tester,
      api: FakeApi(),
      size: desktop,
      location: '/rent?near=asok&max=20000',
    );
    await tester.tap(find.text('Buy').last);
    await tester.pumpAndSettle();
    expect(addressOf(router), '/buy?near=asok');
  });

  testWidgets('a place is found by typing', (tester) async {
    final router = await pumpApp(tester, api: FakeApi(), size: desktop, location: '/rent');
    await tester.tap(find.text('Where'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), 'aso');
    await tester.pumpAndSettle();
    await tester.tap(find.text('Asok').last);
    await tester.pumpAndSettle();
    expect(addressOf(router), '/rent?near=asok');
  });

  testWidgets('a phone keeps its filters in a sheet', (tester) async {
    final router = await pumpApp(tester, api: FakeApi(), size: phone, location: '/rent');
    await tester.tap(find.text('Filters'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Up to ฿15,000'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Show 3 homes'));
    await tester.pumpAndSettle();
    expect(addressOf(router), '/rent?max=15000');
  });

  testWidgets('a phone changes between the list and the map', (tester) async {
    await pumpApp(tester, api: FakeApi(), size: phone, location: '/rent');
    expect(find.byType(ResultsMap), findsNothing);
    await tester.tap(find.text('Map'));
    await tester.pumpAndSettle();
    expect(find.byType(ResultsMap), findsOneWidget);
    expect(find.bySemanticsLabel(RegExp('^฿15.5K, ')), findsOneWidget);
  });

  testWidgets('homes glide to their new places when they are sorted', (tester) async {
    await pumpApp(tester, api: FakeApi(), size: desktop, location: '/rent');
    await tester.tap(find.text('Confirmed most recently'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Highest price first'));

    var hasGlided = false;
    for (var frame = 0; frame < 40; frame++) {
      await tester.pump(const Duration(milliseconds: 16));
      final glides = tester.renderObjectList<RenderGlide>(
        find.byElementPredicate((element) => element.renderObject is RenderGlide),
      );
      expect(glides, isNotEmpty, reason: 'the homes stay while the next search is on its way');
      hasGlided |= glides.any(
        (glide) => (glide.shownAt - glide.localToGlobal(Offset.zero)).distance > 1,
      );
    }
    expect(hasGlided, isTrue);
    await tester.pumpAndSettle();
    expect(tester.widget<PropertyCard>(find.byType(PropertyCard).first).property.id, 'home-2');
  });

  testWidgets('the next homes join the ones on the page', (tester) async {
    final api = FakeApi(homes: 21);
    await pumpApp(tester, api: api, size: desktop, location: '/rent');
    await tester.scrollUntilVisible(
      find.text('Next 20 homes'),
      600,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(find.text('Next 20 homes'));
    await tester.pumpAndSettle();
    expect(api.to('search_homes').last.body, contains('"after_id":"home-19"'));
    expect(find.text('Next 20 homes'), findsNothing);
  });

  testWidgets('an empty search says what to change', (tester) async {
    final router = await pumpApp(
      tester,
      api: FakeApi(homes: 0),
      size: desktop,
      location: '/rent?beds=3',
    );
    expect(find.text('No homes match all of that'), findsOneWidget);
    await tester.tap(find.text('Remove all other filters'));
    await tester.pumpAndSettle();
    expect(addressOf(router), '/rent');
  });

  testWidgets('a failure offers another try', (tester) async {
    final api = FakeApi(isDown: true);
    await pumpApp(tester, api: api, size: desktop, location: '/rent');
    expect(find.text('This page did not load'), findsOneWidget);
    api.isDown = false;
    await tester.tap(find.text('Try again'));
    await tester.pumpAndSettle();
    expect(find.byType(PropertyCard), findsWidgets);
  });

  testWidgets('a search that finds nothing at a station offers the shortest ride that does', (
    tester,
  ) async {
    final router = await pumpApp(
      tester,
      api: FakeApi()..stopsAway = 2,
      size: desktop,
      location: '/rent?near=asok&beds=1',
    );
    await tester.tap(find.textContaining('2 stops').last);
    await tester.pumpAndSettle();
    expect(addressOf(router), '/rent?near=asok&stops=2&beds=1');
    expect(find.byType(PropertyCard), findsWidgets);
  });

  testWidgets('a search that finds nothing anywhere near offers the way back', (tester) async {
    final router = await pumpApp(
      tester,
      api: FakeApi(homes: 0),
      size: desktop,
      location: '/rent?near=asok&beds=3',
    );
    expect(find.textContaining('Look within'), findsNothing);
    await tester.tap(find.text('Remove all other filters'));
    await tester.pumpAndSettle();
    expect(addressOf(router), '/rent?near=asok');
  });
}
