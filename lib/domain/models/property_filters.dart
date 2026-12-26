import 'package:freezed_annotation/freezed_annotation.dart';

import 'city.dart';
import 'property.dart';

part 'property_filters.freezed.dart';

/// [apiName] is what `search_homes` calls it, [order] the same for PostgREST.
enum PropertySort {
  confirmed('confirmed', 'confirmed_at.desc,id.desc'),
  priceLow('price-low', 'price.asc,id.asc'),
  priceHigh('price-high', 'price.desc,id.desc'),
  size('size', 'size_sqm.desc,id.desc');

  const PropertySort(this.apiName, this.order);

  final String apiName;
  final String order;
}

/// Filters beyond place, price and bedrooms, with the only values each one takes. The names are
/// those of the API.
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

  /// A lease length means nothing to a buyer, nor the ownership quota of Thailand to a tenant or
  /// in another country, nor a walk to the station where there is none.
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

/// One search. The address of the page is the source of truth, and this is how the app reads it.
@freezed
abstract class PropertyFilters with _$PropertyFilters {
  const PropertyFilters._();

  const factory PropertyFilters({
    @Default(City.firstId) String cityId,
    @Default(Deal.rent) Deal deal,

    /// The id of a [Place].
    String? near,

    /// How many stops from the station the home may be. 0 is at the station itself.
    @Default(0) int stops,
    int? maxPrice,

    /// 0 is a studio, 3 means three or more.
    int? bedrooms,
    @Default(<ExtraFilter, String>{}) Map<ExtraFilter, String> extras,
    @Default(PropertySort.confirmed) PropertySort sort,
  }) = _PropertyFilters;

  /// Leaves out whatever the API would refuse, because anyone can type an address.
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

  /// Reads back what [toSearch] wrote. A search without a city is one in the first city.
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

  static List<int> budgets(Deal deal, Currency currency) {
    return switch ((currency, deal)) {
      (Currency.thb, Deal.rent) => _times(1000, [
        10,
        12,
        15,
        18,
        20,
        25,
        30,
        35,
        40,
        50,
        60,
        80,
        100,
      ]),
      (Currency.thb, Deal.sale) => _times(1000000, [2, 3, 4, 5, 6, 8, 10, 12, 15, 20, 30]),
      (Currency.mmk, Deal.rent) => _times(1000, [
        500,
        800,
        1000,
        1200,
        1500,
        2000,
        2500,
        3000,
        4000,
        5000,
        8000,
      ]),
      (Currency.mmk, Deal.sale) => _times(1000000, [
        100,
        150,
        200,
        300,
        400,
        500,
        700,
        1000,
        1500,
        2000,
      ]),
    };
  }

  static List<int> _times(int unit, List<int> amounts) => [
    for (final amount in amounts) amount * unit,
  ];

  /// Everything a phone keeps behind one button. The place has its own.
  int get usedCount => extras.length + (maxPrice == null ? 0 : 1) + (bedrooms == null ? 0 : 1);

  /// The same search for the other deal. A budget for one says nothing about the other.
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

  /// Null takes the filter away.
  PropertyFilters withExtra(ExtraFilter extra, String? value) {
    return copyWith(
      extras: {
        for (final other in extras.entries)
          if (other.key != extra) other.key: other.value,
        extra: ?value,
      },
    );
  }

  /// The same place without any other filter.
  PropertyFilters cleared() =>
      PropertyFilters(cityId: cityId, deal: deal, near: near, stops: stops, sort: sort);

  /// The object that `search_homes` and `search_buildings` read. It leaves out empty filters.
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
