import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:homefindr/presentation/widgets/building/lift.dart';
import 'package:homefindr/presentation/widgets/common/tick_box.dart';

import '../support/fake_api.dart';
import '../support/pump_app.dart';

void main() {
  setUpAll(loadAppFonts);
  final desktop = screens['desktop']!;

  testWidgets('ticked homes follow the visitor to a table', (tester) async {
    final router = await pumpApp(
      tester,
      api: FakeApi(homes: 5),
      size: const Size(1440, 2400),
      location: '/rent',
    );
    for (var card = 0; card < 3; card++) {
      await tester.tap(find.byType(TickBox).at(card));
      await tester.pumpAndSettle();
    }
    expect(tester.widget<TickBox>(find.byType(TickBox).at(3)).onChanged, isNull);

    await tester.tap(find.text('Compare 3 homes'));
    await tester.pumpAndSettle();
    expect(addressOf(router), '/compare?homes=home-0-rent,home-1-rent,home-2-rent');
    // One home has the lowest price, the lowest price per sqm, advance, deposit and total.
    expect(find.text('Lowest'), findsNWidgets(5));
    expect(find.text('Compare 3 homes'), findsNothing);

    await tester.tap(find.bySemanticsLabel(RegExp('^Remove ')).first);
    await tester.pumpAndSettle();
    expect(addressOf(router), '/compare?homes=home-1-rent,home-2-rent');
  });

  testWidgets('clearing puts the tray away', (tester) async {
    await pumpApp(tester, api: FakeApi(), size: desktop, location: '/rent');
    await tester.tap(find.byType(TickBox).first);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Clear'));
    await tester.pumpAndSettle();
    expect(find.text('Compare 1 home'), findsNothing);
  });

  group('the lift', () {
    testWidgets('starts at the lowest floor with a home', (tester) async {
      await pumpApp(tester, api: FakeApi(), size: desktop, location: '/buildings/sky-tower');
      expect(find.text('Floor 8, 1 home available'), findsOneWidget);
    });

    testWidgets('starts where the address says', (tester) async {
      await pumpApp(
        tester,
        api: FakeApi(),
        size: desktop,
        location: '/buildings/sky-tower?floor=12',
      );
      expect(find.text('Floor 12, no homes available'), findsOneWidget);
    });

    testWidgets('rides by finger, key and button', (tester) async {
      await pumpApp(tester, api: FakeApi(), size: desktop, location: '/buildings/sky-tower');
      final shaft = find.byType(LiftShaft);

      await tester.tapAt(tester.getTopLeft(shaft) + const Offset(20, 4));
      await tester.pumpAndSettle();
      expect(find.text('Floor 23, no homes available'), findsOneWidget);

      await tester.drag(shaft, Offset(0, tester.getSize(shaft).height));
      await tester.pumpAndSettle();
      expect(find.text('Floor 1, no homes available'), findsOneWidget);

      Focus.of(
        tester.element(find.descendant(of: shaft, matching: find.byType(MouseRegion))),
      ).requestFocus();
      await tester.pump();
      await tester.sendKeyEvent(LogicalKeyboardKey.pageUp);
      await tester.pump();
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowUp);
      await tester.pumpAndSettle();
      expect(find.text('Floor 7, no homes available'), findsOneWidget);

      await tester.tap(find.text('9').last);
      await tester.pumpAndSettle();
      expect(find.text('Floor 9, 1 home available'), findsOneWidget);
    });
  });
}
