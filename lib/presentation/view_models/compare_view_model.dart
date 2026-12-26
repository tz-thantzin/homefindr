import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/providers/api_providers.dart';
import '../../core/providers/compare_provider.dart';
import '../../core/providers/place_providers.dart';
import '../../core/utils/money.dart';
import '../../domain/models/city.dart';
import '../../domain/models/property.dart';
import '../../l10n/app_localizations.dart';
import '../extensions/property_text.dart';

final RegExp _slug = RegExp(r'^[a-z0-9-]{1,80}$');

/// The slugs in an address, each once and never more than fit beside each other.
List<String> readComparedSlugs(String? query) =>
    {...?query?.split(',').where(_slug.hasMatch)}.take(kMostCompared).toList();

typedef ComparedProperty = ({Property property, City city});

/// The homes of one comparison, in the order of its address. The key is their slugs, with commas.
final comparisonProvider = FutureProvider.autoDispose.family<List<ComparedProperty>, String>((
  ref,
  slugs,
) async {
  final order = slugs.split(',');
  final (homes, cities) = await (
    ref.watch(propertyRepositoryProvider).findBySlugs(order),
    ref.watch(citiesProvider.future),
  ).wait;
  final cityById = {for (final city in cities) city.id: city};
  homes.sort((one, other) => order.indexOf(one.slug).compareTo(order.indexOf(other.slug)));
  return [
    for (final home in homes)
      if (cityById[home.building.cityId] case final city?) (property: home, city: city),
  ];
});

typedef CompareCell = ({String text, bool isLowest});
typedef CompareRow = ({String label, List<CompareCell> cells});

/// Every line of the table, for homes in the order of its columns.
List<CompareRow> compareRows(List<ComparedProperty> homes, AppLocalizations words) {
  // A rent against a price, or baht against kyat, has no lowest.
  final isComparable =
      {for (final (:property, :city) in homes) (property.deal, city.currency)}.length == 1;

  CompareRow amounts(String label, num? Function(Property property) amountOf) {
    final values = [for (final home in homes) amountOf(home.property)?.round()];
    final lowest = isComparable ? _onlyLowest(values) : null;
    return (
      label: label,
      cells: [
        for (final (index, value) in values.indexed)
          (
            text: value == null ? '–' : formatMoney(value, homes[index].city.currency),
            isLowest: value != null && value == lowest,
          ),
      ],
    );
  }

  CompareRow texts(String label, String Function(ComparedProperty home) textOf) =>
      (label: label, cells: [for (final home in homes) (text: textOf(home), isLowest: false)]);

  num? months(Property property, int? count) =>
      property.isRent ? property.price * (count ?? 0) : null;

  return [
    amounts(words.compare_price, (home) => home.price),
    amounts(words.compare_per_sqm, (home) => home.price / home.sizeSqm),
    if (homes.any((home) => home.property.isRent)) ...[
      amounts(words.compare_advance, (home) => months(home, home.advanceMonths)),
      amounts(words.compare_deposit, (home) => months(home, home.depositMonths)),
      amounts(words.move_in_total, (home) => home.isRent ? home.moveInCost : null),
    ],
    if (homes.any((home) => !home.property.isRent)) ...[
      amounts(words.booking_deposit, (home) => home.isRent ? null : home.bookingDeposit),
      amounts(
        words.loan_down,
        (home) => switch (home.downPaymentPercent) {
          final percent? when !home.isRent => home.price * percent / 100,
          _ => null,
        },
      ),
    ],
    texts(words.size, (home) => words.size_value(formatSize(home.property.sizeSqm))),
    texts(words.bedrooms, (home) => words.bedrooms_value(home.property.bedrooms)),
    texts(words.bathrooms, (home) => '${home.property.bathrooms}'),
    texts(words.floor, (home) => words.floorOf(home.property)),
    texts(words.compare_station, (home) => words.placeOf(home.property.building, home.city)),
    if (homes.any((home) => home.property.building.shoppingCenter != null))
      texts(
        words.nearest_shopping_center,
        (home) => words.shoppingCenterOf(home.property.building) ?? '–',
      ),
    texts(
      words.facing,
      (home) => switch (home.property.facing) {
        final side? => words.facing_value(side),
        null => words.ask_agent_short,
      },
    ),
    texts(words.furnishing, (home) => words.furnishing_value(home.property.furnishing.name)),
    texts(words.pets, (home) => home.property.petsAllowed ? words.pets_yes : words.pets_no),
    texts(words.built, (home) => '${home.property.building.builtIn}'),
  ];
}

/// Null unless every amount is known and a single one is the lowest.
int? _onlyLowest(List<int?> amounts) {
  final known = amounts.nonNulls.toList()..sort();
  if (known.length < 2 || known.length < amounts.length || known[0] == known[1]) return null;
  return known.first;
}
