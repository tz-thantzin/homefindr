import 'package:flutter_test/flutter_test.dart';
import 'package:homefindr/core/config/app_config.dart';
import 'package:homefindr/domain/models/loan.dart';
import 'package:homefindr/domain/models/property.dart';
import 'package:homefindr/domain/models/transit.dart';

import '../support/fake_api.dart';

void main() {
  group('Loan', () {
    test('matches the usual formula', () {
      const loan = Loan(price: 5000000);
      expect(loan.borrowed, 4000000);
      expect(loan.monthly, closeTo(25772, 1));
      expect(loan.interest, closeTo(3731600, 1000));
    });

    test('splits the price evenly without interest', () {
      expect(const Loan(price: 1200000, downPaymentPercent: 0, years: 10, rate: 0).monthly, 10000);
    });
  });

  group('stationsWithin', () {
    const links = [
      StationLink(fromId: 'a', toId: 'b', stops: 1),
      StationLink(fromId: 'b', toId: 'c', stops: 1),
      StationLink(fromId: 'b', toId: 'x', stops: 0),
    ];

    test('counts changing lines on foot as no stops', () {
      expect(stationsWithin(links, 'a', 1), {'a': 0, 'b': 1, 'x': 1});
    });

    test('is the station alone at zero stops', () {
      expect(stationsWithin(links, 'b', 0), {'b': 0});
    });
  });

  group('Property', () {
    test('reads a row of the API', () {
      final property = Property.fromJson(propertyJson(withAgent: true));
      expect(property.building.district?.nameEn, 'Watthana');
      expect(property.lineId, 'nextkey-sample');
      expect(property.agent?.agencyName, 'Nine Doors');
      expect(property.photos.first.url, '${AppConfig.siteUrl}/samples/sofa-0.webp');
      expect(property.moveInCost, 46500);
    });

    test('refuses a LINE id that is not one', () {
      final json = propertyJson()..['contact'] = {'shown_line': 'https://example.com/x'};
      expect(Property.fromJson(json).lineId, isNull);
    });

    test('is gone once nobody confirms it', () {
      GoneReason? reason(Map<String, Object?> json) =>
          Property.fromJson(json).goneReason(DateTime.now());
      expect(reason(propertyJson()), isNull);
      expect(reason(propertyJson(age: const Duration(days: 15))), GoneReason.unconfirmed);
      expect(reason(propertyJson(status: 'rented')), GoneReason.rented);
      expect(reason(propertyJson(status: 'something-new')), GoneReason.unconfirmed);
    });
  });
}
