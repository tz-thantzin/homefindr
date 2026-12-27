import 'city.dart';
import 'property.dart';
import 'property_filters.dart';

// Readable search URLs, e.g. `/rent/bangkok/ari/2-bedrooms`. They hold a place, plus either a
// bedroom count or a budget. Any other combination of filters goes into the query string.

final RegExp _place = RegExp(r'^[a-z0-9-]{1,60}$');
final RegExp _budget = RegExp(r'^under-(\d{1,12})$');

String _bedroomsPart(int bedrooms) => switch (bedrooms) {
  0 => 'studio',
  1 => '1-bedroom',
  _ => '$bedrooms-bedrooms',
};

/// Path segments after `/rent` or `/buy`.
List<String> landingSegments(PropertyFilters filters) => [
  filters.cityId,
  ?filters.near,
  if (filters.bedrooms case final bedrooms?)
    _bedroomsPart(bedrooms)
  else if (filters.maxPrice case final price?)
    'under-$price',
];

/// Returns null if the segments don't form a valid search. Doesn't check that the place exists.
PropertyFilters? readLanding(Deal deal, List<String> segments) {
  if (segments.isEmpty || segments.length > 3 || !segments.every(_place.hasMatch)) return null;
  final everything = PropertyFilters(cityId: segments.first, deal: deal);
  final rest = segments.skip(1).toList();
  if (rest.isEmpty) return everything;

  final last = rest.last;
  final bedrooms = PropertyFilters.bedroomChoices
      .where((count) => _bedroomsPart(count) == last)
      .firstOrNull;
  final maxPrice = int.tryParse(_budget.firstMatch(last)?[1] ?? '');
  final hasChoice = bedrooms != null || maxPrice != null;
  if (rest.length == 2 && !hasChoice) return null;
  return everything.copyWith(
    near: hasChoice && rest.length == 1 ? null : rest.first,
    bedrooms: bedrooms,
    maxPrice: maxPrice,
  );
}

/// Variations of a search that have their own URL: by bedrooms, then by budget.
List<PropertyFilters> narrowerSearches(PropertyFilters filters, Currency currency) {
  final place = PropertyFilters(cityId: filters.cityId, deal: filters.deal, near: filters.near);
  final budgets = PropertyFilters.budgets(filters.deal, currency);
  return [
    for (final count in PropertyFilters.bedroomChoices) place.copyWith(bedrooms: count),
    // Skip the two lowest budgets, which rarely match anything, then take every other one.
    for (var step = 2; step < budgets.length; step += 2) place.copyWith(maxPrice: budgets[step]),
  ];
}
