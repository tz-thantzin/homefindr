import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:homefindr/presentation/widgets/common/app_glyph.dart';
import 'package:homefindr/presentation/widgets/property/property_badges.dart';
import 'package:homefindr/presentation/widgets/property/property_card.dart';

import '../support/fake_api.dart';
import '../support/pump_app.dart';

void main() {
  setUpAll(loadAppFonts);
  final desktop = screens['desktop']!;

  bool hasFilledHeart(WidgetTester tester) => tester
      .widgetList<GlyphIcon>(
        find.descendant(of: find.byType(SaveButton).first, matching: find.byType(GlyphIcon)),
      )
      .any((icon) => icon.glyph == AppGlyph.heartFilled);

  testWidgets('a stranger signs in with a code and comes back to the search', (tester) async {
    final api = FakeApi();
    final router = await pumpApp(tester, api: api, size: desktop, location: '/rent?beds=1');
    await tester.tap(find.byType(SaveButton).first);
    await tester.pumpAndSettle();
    expect(addressOf(router), startsWith('/account?next='));

    await tester.enterText(find.byType(TextField), 'nobody');
    await tester.tap(find.text('Email me a code'));
    await tester.pumpAndSettle();
    expect(find.text('Write an email address, like name@example.com.'), findsOneWidget);
    expect(api.to('otp'), isEmpty);

    await tester.enterText(find.byType(TextField), 'Me@example.com ');
    await tester.tap(find.text('Email me a code'));
    await tester.pumpAndSettle();
    expect(api.to('otp').single.body, contains('"me@example.com"'));

    await tester.enterText(find.byType(TextField), '000000');
    await tester.testTextInput.receiveAction(TextInputAction.done);
    await tester.pumpAndSettle();
    expect(find.textContaining('That code is wrong'), findsOneWidget);

    await tester.enterText(find.byType(TextField), '123 456');
    await tester.testTextInput.receiveAction(TextInputAction.done);
    await tester.pumpAndSettle();
    expect(addressOf(router), '/rent?beds=1');
  });

  testWidgets('a saved home is in the account until its heart is pressed again', (tester) async {
    final api = FakeApi();
    final router = await pumpApp(
      tester,
      api: api,
      size: desktop,
      location: '/rent',
      isSignedIn: true,
    );
    await tester.tap(find.byType(SaveButton).first);
    await tester.pumpAndSettle();
    expect(api.savedHomes, ['home-0']);
    expect(hasFilledHeart(tester), isTrue);

    router.go('/account');
    await tester.pumpAndSettle();
    expect(find.byType(PropertyCard), findsOneWidget);
    await tester.tap(find.byType(SaveButton));
    await tester.pumpAndSettle();
    expect(find.byType(PropertyCard), findsNothing);
  });

  testWidgets('the heart goes back when the server says no', (tester) async {
    final api = FakeApi()..refusesWrites = true;
    await pumpApp(tester, api: api, size: desktop, location: '/rent', isSignedIn: true);
    await tester.tap(find.byType(SaveButton).first);
    await tester.pumpAndSettle();
    expect(hasFilledHeart(tester), isFalse);
  });

  testWidgets('a search is saved with its own consent to emails', (tester) async {
    final api = FakeApi();
    final router = await pumpApp(
      tester,
      api: api,
      size: desktop,
      location: '/rent?near=asok',
      isSignedIn: true,
    );
    await tester.tap(find.text('Save this search'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Save').last);
    await tester.pumpAndSettle();
    expect(find.text('Search saved'), findsOneWidget);
    expect(api.savedSearches.single['emails_alerts'], isFalse);

    await tester.tap(find.text('See your saved searches'));
    await tester.pumpAndSettle();
    expect(addressOf(router), '/account');
    await tester.tap(find.text('Email me new homes'));
    await tester.pumpAndSettle();
    expect(api.savedSearches.single['emails_alerts'], isTrue);
    await tester.tap(find.text('Remove'));
    await tester.pumpAndSettle();
    expect(api.savedSearches, isEmpty);
  });

  testWidgets('signing out shows the way back in', (tester) async {
    await pumpApp(tester, api: FakeApi(), size: desktop, location: '/account', isSignedIn: true);
    await tester.tap(find.text('Sign out'));
    await tester.pumpAndSettle();
    expect(find.text('Email me a code'), findsOneWidget);
  });
}
