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

/// Option lists shared by the filter controls.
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
      // The URL may contain a budget that isn't one of our presets.
      ?filters.maxPrice,
    }.toList()..sort())
      (value: price, label: up_to(formatMoney(price, city.currency))),
  ];

  /// Submit button label with a live result count. Null while counting.
  String showHomes(int? count) => switch (count) {
    null => updating,
    0 => show_nearby,
    final count => show_results(count),
  };

  List<Option<String?>> optionsOf(ExtraFilter extra) => [
    (value: null, label: any),
    for (final value in extra.options) (value: value, label: extraValue(extra, value)),
  ];
}

/// Secondary filters: size, floor, furnishing and so on.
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
    final l10n = context.localization;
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
            legend: l10n.extraName(extra),
            options: l10n.optionsOf(extra),
            value: filters.extras[extra],
            onChanged: (value) => onChanged(filters.withExtra(extra, value)),
          ),
      ],
    );
  }
}
