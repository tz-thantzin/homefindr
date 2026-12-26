import 'package:flutter/material.dart';

import '../../../core/constants/constant_sizes.dart';
import '../../../core/extensions/context_ex.dart';
import '../../../core/utils/money.dart';
import '../../../domain/models/city.dart';
import '../../../domain/models/property.dart';
import '../../../domain/models/property_filters.dart';
import '../../../l10n/app_localizations.dart';
import '../../extensions/property_text.dart';
import '../common/choice.dart';

typedef FiltersChanged = ValueChanged<PropertyFilters>;

/// The options of the filters, for whichever control shows them.
extension FilterOptions on AppLocalizations {
  List<Option<Deal>> get dealOptions => [
    (value: Deal.rent, label: deal_rent),
    (value: Deal.sale, label: deal_sale),
  ];

  List<Option<int?>> get bedroomOptions => [
    (value: null, label: any),
    for (final count in PropertyFilters.bedroomChoices)
      (value: count, label: bedrooms_option(count)),
  ];

  List<Option<int?>> budgetOptions(PropertyFilters filters, City city) => [
    (value: null, label: any_price),
    for (final price in {
      ...PropertyFilters.budgets(filters.deal, city.currency),
      // An address may hold a price that is not in the list.
      ?filters.maxPrice,
    }.toList()..sort())
      (value: price, label: up_to(formatMoney(price, city.currency))),
  ];

  List<Option<String?>> optionsOf(ExtraFilter extra) => [
    (value: null, label: any),
    for (final value in extra.options) (value: value, label: extraValue(extra, value)),
  ];
}

/// The filters beyond place, price and bedrooms.
class ExtraFilterFields extends StatelessWidget {
  const ExtraFilterFields({
    super.key,
    required this.filters,
    required this.city,
    required this.hasTrains,
    required this.onChanged,
  });

  final PropertyFilters filters;
  final City city;
  final bool hasTrains;
  final FiltersChanged onChanged;

  @override
  Widget build(BuildContext context) {
    final words = context.localization;
    final extras = ExtraFilter.available(
      deal: filters.deal,
      isInThailand: city.isInThailand,
      hasTrains: hasTrains,
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: s24,
      children: [
        for (final extra in extras)
          ChoiceWrap<String?>(
            legend: words.extraName(extra),
            options: words.optionsOf(extra),
            value: filters.extras[extra],
            onChanged: (value) => onChanged(filters.withExtra(extra, value)),
          ),
      ],
    );
  }
}
