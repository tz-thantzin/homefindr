import 'package:flutter_test/flutter_test.dart';
import 'package:homefindr/domain/models/city.dart';
import 'package:homefindr/domain/models/property.dart';
import 'package:homefindr/domain/models/property_filters.dart';

void main() {
  group('PropertyFilters.fromQuery', () {
    test('reads back what toQuery wrote', () {
      const filters = PropertyFilters(
        cityId: 'yangon',
        deal: Deal.sale,
        near: 'asok',
        stops: 3,
        maxPrice: 5000000,
        bedrooms: 0,
        extras: {ExtraFilter.pets: 'yes', ExtraFilter.minFloor: '10'},
        sort: PropertySort.priceLow,
      );
      expect(PropertyFilters.fromQuery(Deal.sale, filters.toQuery()), filters);
    });

    test('leaves out what the API would refuse', () {
      final filters = PropertyFilters.fromQuery(Deal.rent, {
        'city': "bangkok'; drop",
        'near': 'UPPER CASE',
        'stops': '3',
        'max': '-5',
        'beds': '9',
        'minFloor': '11',
        'sort': 'random',
      });
      expect(filters, const PropertyFilters());
    });

    test('ignores stops without a place to count them from', () {
      expect(PropertyFilters.fromQuery(Deal.rent, {'stops': '4'}).stops, 0);
    });
  });

  test('toSearch sends only the filters in use', () {
    const filters = PropertyFilters(near: 'asok', bedrooms: 0);
    expect(filters.toSearch(), {'city': 'bangkok', 'deal': 'rent', 'near': 'asok', 'bedrooms': 0});
  });

  test('another deal drops the budget and what only fits the last one', () {
    const rent = PropertyFilters(
      maxPrice: 20000,
      bedrooms: 2,
      extras: {ExtraFilter.maxLease: '6', ExtraFilter.pets: 'yes'},
    );
    expect(
      rent.withDeal(Deal.sale),
      const PropertyFilters(deal: Deal.sale, bedrooms: 2, extras: {ExtraFilter.pets: 'yes'}),
    );
  });

  test('withExtra replaces a value and takes it away again', () {
    final filters = const PropertyFilters().withExtra(ExtraFilter.minSize, '40');
    expect(filters.withExtra(ExtraFilter.minSize, '60').extras, {ExtraFilter.minSize: '60'});
    expect(filters.withExtra(ExtraFilter.minSize, null).extras, isEmpty);
  });

  test('budgets grow and suit the currency', () {
    for (final deal in Deal.values) {
      for (final currency in Currency.values) {
        final budgets = PropertyFilters.budgets(deal, currency);
        expect(budgets, [...budgets]..sort());
      }
    }
  });

  test('the filters on offer fit the city and the deal', () {
    final inYangon = ExtraFilter.available(deal: Deal.sale, isInThailand: false, hasTrains: false);
    expect(inYangon, isNot(contains(ExtraFilter.quota)));
    expect(inYangon, isNot(contains(ExtraFilter.maxMetres)));
    expect(inYangon, isNot(contains(ExtraFilter.maxLease)));
  });
}
