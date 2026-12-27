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

/// Parses the slugs from the URL, without duplicates and capped at [kMostCompared].
List<String> readComparedSlugs(String? query) =>
    {...?query?.split(',').where(_slug.hasMatch)}.take(kMostCompared).toList();

typedef ComparedProperty = ({Property property, City city});

/// Homes in the order of the URL. The key is a comma-separated list of slugs.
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
  homes.sort((a, b) => order.indexOf(a.slug).compareTo(order.indexOf(b.slug)));
  return [
    for (final home in homes)
      if (cityById[home.building.cityId] case final city?) (property: home, city: city),
  ];
});

typedef CompareCell = ({String text, bool isLowest});
typedef CompareRow = ({String label, List<CompareCell> cells});

/// Table rows, with cells in the same order as [homes].
List<CompareRow> compareRows(List<ComparedProperty> homes, AppLocalizations l10n) {
  // Rent vs. price or THB vs. MMK can't be compared.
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
    amounts(l10n.compare_price, (home) => home.price),
    amounts(l10n.compare_per_sqm, (home) => home.price / home.sizeSqm),
    if (homes.any((home) => home.property.isRent)) ...[
      amounts(l10n.compare_advance, (home) => months(home, home.advanceMonths)),
      amounts(l10n.compare_deposit, (home) => months(home, home.depositMonths)),
      amounts(l10n.move_in_total, (home) => home.isRent ? home.moveInCost : null),
    ],
    if (homes.any((home) => !home.property.isRent)) ...[
      amounts(l10n.booking_deposit, (home) => home.isRent ? null : home.bookingDeposit),
      amounts(
        l10n.loan_down,
        (home) => switch (home.downPaymentPercent) {
          final percent? when !home.isRent => home.price * percent / 100,
          _ => null,
        },
      ),
    ],
    texts(l10n.size, (home) => l10n.size_value(formatSize(home.property.sizeSqm))),
    texts(l10n.bedrooms, (home) => l10n.bedrooms_value(home.property.bedrooms)),
    texts(l10n.bathrooms, (home) => '${home.property.bathrooms}'),
    texts(l10n.floor, (home) => l10n.floorOf(home.property)),
    texts(l10n.compare_station, (home) => l10n.placeOf(home.property.building, home.city)),
    if (homes.any((home) => home.property.building.shoppingCenter != null))
      texts(
        l10n.nearest_shopping_center,
        (home) => l10n.shoppingCenterOf(home.property.building) ?? '–',
      ),
    texts(
      l10n.facing,
      (home) => switch (home.property.facing) {
        final side? => l10n.facing_value(side),
        null => l10n.ask_agent_short,
      },
    ),
    texts(l10n.furnishing, (home) => l10n.furnishing_value(home.property.furnishing.name)),
    texts(l10n.pets, (home) => home.property.petsAllowed ? l10n.pets_yes : l10n.pets_no),
    texts(l10n.built, (home) => '${home.property.building.builtIn}'),
  ];
}

/// The lowest amount, or null if some are missing or it's a tie.
int? _onlyLowest(List<int?> amounts) {
  final known = amounts.nonNulls.toList()..sort();
  if (known.length < 2 || known.length < amounts.length || known[0] == known[1]) return null;
  return known.first;
}
