import 'package:freezed_annotation/freezed_annotation.dart';

import 'city.dart';
import 'property.dart';

part 'property_filters.freezed.dart';

/// [apiName] is the sort key for `search_homes`, [order] the matching PostgREST clause.
enum PropertySort {
  confirmed('confirmed', 'confirmed_at.desc,id.desc'),
  priceLow('price-low', 'price.asc,id.asc'),
  priceHigh('price-high', 'price.desc,id.desc'),
  size('size', 'size_sqm.desc,id.desc');

  const PropertySort(this.apiName, this.order);

  final String apiName;
  final String order;
}

/// Secondary filters and their allowed values. Case names match the API.
enum ExtraFilter {
  minSize(['30', '40', '60', '80', '120']),
  minBathrooms(['2', '3']),
  furnishing(['furnished', 'partly', 'unfurnished']),
  minFloor(['10', '20', '30']),
  pets(['yes']),
  maxLease(['6']),
  quota(['foreign', 'thai']),
  builtAfter(['2010', '2015', '2020']),
  maxMetres(['200', '300', '500']);

  const ExtraFilter(this.options);

  final List<String> options;

  /// Hides filters that don't apply: lease length when buying, foreign quota outside Thai sales,
  /// and walking distance in cities without trains.
  static List<ExtraFilter> available({
    required Deal deal,
    required bool isInThailand,
    required bool hasTrains,
  }) {
    return [
      for (final extra in values)
        if (switch (extra) {
          quota => deal == Deal.sale && isInThailand,
          maxLease => deal == Deal.rent,
          maxMetres => hasTrains,
          _ => true,
        })
          extra,
    ];
  }
}

/// A single search. The URL is the source of truth, and this is its parsed form.
@freezed
abstract class PropertyFilters with _$PropertyFilters {
  const PropertyFilters._();

  const factory PropertyFilters({
    @Default(City.firstId) String cityId,
    @Default(Deal.rent) Deal deal,

    /// ID of a `Place`.
    String? near,

    /// Max train stops from the station. 0 means the station itself.
    @Default(0) int stops,
    int? maxPrice,

    /// 0 is a studio, 3 means three or more.
    int? bedrooms,
    @Default(<ExtraFilter, String>{}) Map<ExtraFilter, String> extras,
    @Default(PropertySort.confirmed) PropertySort sort,
  }) = _PropertyFilters;

  /// Drops anything invalid, since the URL is user input.
  factory PropertyFilters.fromQuery(Deal deal, Map<String, String> query) {
    int? number(String key, {required int most}) {
      final value = int.tryParse(query[key] ?? '');
      return value != null && value >= 0 && value <= most ? value : null;
    }

    String? id(String key) {
      final value = query[key];
      return value != null && _idPattern.hasMatch(value) ? value : null;
    }

    final near = id('near');
    final maxPrice = number('max', most: 100000000000);
    return PropertyFilters(
      cityId: id('city') ?? City.firstId,
      deal: deal,
      near: near,
      stops: near == null ? 0 : number('stops', most: mostStops) ?? 0,
      maxPrice: maxPrice == 0 ? null : maxPrice,
      bedrooms: number('beds', most: 3),
      extras: {
        for (final extra in ExtraFilter.values)
          if (extra.options.contains(query[extra.name])) extra: query[extra.name]!,
      },
      sort: PropertySort.values.firstWhere(
        (sort) => sort.apiName == query['sort'],
        orElse: () => PropertySort.confirmed,
      ),
    );
  }

  /// Inverse of [toSearch]. A missing city means the default one.
  factory PropertyFilters.fromSearch(Map<String, dynamic> search) => PropertyFilters(
    cityId: search['city'] as String? ?? City.firstId,
    deal: Deal.values.byName(search['deal'] as String),
    near: search['near'] as String?,
    stops: search['stops'] as int? ?? 0,
    maxPrice: (search['maxPrice'] as num?)?.round(),
    bedrooms: search['bedrooms'] as int?,
    extras: {
      for (final extra in ExtraFilter.values)
        if (search[extra.name] case final String value) extra: value,
    },
  );

  static final RegExp _idPattern = RegExp(r'^[a-z0-9-]{1,60}$');

  static const List<int> bedroomChoices = [0, 1, 2, 3];
  static const List<int> stopChoices = [0, 1, 2, 3, 4, 6, 8, mostStops];
  static const int mostStops = 10;

  // Budget presets, in thousands for rent and millions for sale.
  static const _thbRents = [10, 12, 15, 18, 20, 25, 30, 35, 40, 50, 60, 80, 100];
  static const _mmkRents = [500, 800, 1000, 1200, 1500, 2000, 2500, 3000, 4000, 5000, 8000];
  static const _thbPrices = [2, 3, 4, 5, 6, 8, 10, 12, 15, 20, 30];
  static const _mmkPrices = [100, 150, 200, 300, 400, 500, 700, 1000, 1500, 2000];

  static List<int> budgets(Deal deal, Currency currency) {
    final (presets, unit) = switch ((deal, currency)) {
      (Deal.rent, Currency.thb) => (_thbRents, 1000),
      (Deal.rent, Currency.mmk) => (_mmkRents, 1000),
      (Deal.sale, Currency.thb) => (_thbPrices, 1000000),
      (Deal.sale, Currency.mmk) => (_mmkPrices, 1000000),
    };
    return [for (final amount in presets) amount * unit];
  }

  /// Badge count for the filter button on mobile. The place isn't included, it has its own button.
  int get usedCount => extras.length + (maxPrice == null ? 0 : 1) + (bedrooms == null ? 0 : 1);

  /// Switches between rent and sale. The budget is reset because the ranges don't compare.
  PropertyFilters withDeal(Deal deal) {
    return copyWith(
      deal: deal,
      maxPrice: null,
      extras: {
        for (final MapEntry(:key, :value) in extras.entries)
          if (key != ExtraFilter.quota && key != ExtraFilter.maxLease) key: value,
      },
    );
  }

  /// Pass null to remove the filter.
  PropertyFilters withExtra(ExtraFilter extra, String? value) {
    return copyWith(
      extras: {
        for (final other in extras.entries)
          if (other.key != extra) other.key: other.value,
        extra: ?value,
      },
    );
  }

  /// Keeps the place and drops every other filter.
  PropertyFilters cleared() =>
      PropertyFilters(cityId: cityId, deal: deal, near: near, stops: stops, sort: sort);

  /// Payload for `search_homes` and `search_buildings`. Unset filters are left out.
  Map<String, Object> toSearch() => {
    'city': cityId,
    'deal': deal.name,
    'near': ?near,
    if (stops > 0) 'stops': stops,
    'maxPrice': ?maxPrice,
    'bedrooms': ?bedrooms,
    for (final MapEntry(:key, :value) in extras.entries) key.name: value,
  };

  Map<String, String> toQuery() => {
    if (cityId != City.firstId) 'city': cityId,
    'near': ?near,
    if (near != null && stops > 0) 'stops': '$stops',
    if (maxPrice != null) 'max': '$maxPrice',
    if (bedrooms != null) 'beds': '$bedrooms',
    for (final MapEntry(:key, :value) in extras.entries) key.name: value,
    if (sort != PropertySort.confirmed) 'sort': sort.apiName,
  };
}
