import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:homefindr/presentation/widgets/property/loan_calculator.dart';
import 'package:homefindr/core/providers/locale_provider.dart';
import 'package:homefindr/presentation/widgets/property/property_card.dart';

import '../support/fake_api.dart';
import '../support/pump_app.dart';

/// Every page on every screen. An overflow or any other error while drawing fails the test.
void main() {
  setUpAll(loadAppFonts);

  const pages = {
    '/': 'Find a home in Bangkok that is really available',
    '/rent': 'Homes to rent in Bangkok',
    '/buy?near=asok&stops=2': 'Homes for sale within 2 stops of Asok',
    '/property/home-0-rent': '1 bedroom, 36 sqm to rent near Asok',
    '/property/home-0-sale': 'What a loan would cost',
    '/projects': 'New projects in Bangkok',
    '/projects/suan-fah': 'How you pay',
    '/rent/bangkok/asok/2-bedrooms': 'Homes to rent near Asok: 2 bedrooms',
    '/rent/bangkok/no-such-place': 'There is no page at this address',
    '/buildings/sky-tower': 'Take the lift',
    '/buildings/missing': 'There is no page at this address',
    '/compare': 'Tick Compare on up to three homes, and they appear here side by side.',
    '/compare?homes=home-1-rent,home-2-rent,home-0-rent': 'Price per sqm',
    '/account': 'Save homes and searches. We email you a code, so there is no password.',
    '/saved': 'Save homes and searches. We email you a code, so there is no password.',
    '/pages/privacy': 'Who we are',
    '/pages/missing': 'There is no page at this address',
    // Next Key has neither of these.
    '/contact': 'There is no page at this address',
    '/property/missing': 'There is no page at this address',
    '/no-such-page': 'There is no page at this address',
  };

  for (final MapEntry(key: screen, value: size) in screens.entries) {
    for (final MapEntry(key: location, value: text) in pages.entries) {
      testWidgets('$location on a $screen', (tester) async {
        await pumpApp(tester, api: FakeApi(), size: size, location: location);
        expect(find.text(text), findsOneWidget);
      });
    }
  }

  for (final locale in kSupportedLocales.skip(1)) {
    for (final location in [
      '/',
      '/rent',
      '/property/home-0-rent',
      '/buildings/sky-tower',
      '/compare?homes=home-1-rent,home-2-rent',
      '/account',
      '/pages/privacy',
    ]) {
      testWidgets('$location on a phone in $locale', (tester) async {
        await pumpApp(
          tester,
          api: FakeApi(),
          size: screens['phone']!,
          location: location,
          locale: locale,
        );
        expect(find.byType(CustomScrollView), findsOneWidget);
      });
    }
  }

  for (final MapEntry(key: screen, value: size) in screens.entries) {
    testWidgets('an account on a $screen', (tester) async {
      final api = FakeApi()
        ..savedHomes.addAll(['home-0', 'home-1', 'hidden'])
        ..savedSearches.add({
          'id': 'search-0',
          'filters': {'city': 'bangkok', 'deal': 'rent', 'near': 'asok', 'bedrooms': 2},
          'emails_alerts': true,
        });
      await pumpApp(tester, api: api, size: size, location: '/account', isSignedIn: true);
      expect(find.byType(PropertyCard), findsNWidgets(2));
      expect(find.textContaining('1 saved home is hidden'), findsOneWidget);
      expect(find.text('Homes to rent near Asok'), findsOneWidget);
      expect(find.text('Can I see it on Saturday?'), findsOneWidget);
    });
  }

  testWidgets('the price of a home for sale leads to its loan', (tester) async {
    await pumpApp(
      tester,
      api: FakeApi(),
      size: screens['desktop']!,
      location: '/property/home-0-sale',
    );
    final calculator = find.byType(LoanCalculator);
    final before = tester.getTopLeft(calculator).dy;
    await tester.ensureVisible(find.text('Change the loan'));
    await tester.tap(find.text('Change the loan'));
    await tester.pumpAndSettle();
    expect(tester.getTopLeft(calculator).dy, allOf(lessThan(500), lessThan(before)));
  });
}
