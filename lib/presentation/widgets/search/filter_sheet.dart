import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/constants/constant_colors.dart';
import '../../../core/constants/constant_sizes.dart';
import '../../../core/extensions/context_ex.dart';
import '../../../core/extensions/theme_ex.dart';
import '../../../core/providers/place_providers.dart';
import '../../../core/providers/property_providers.dart';
import '../../../domain/models/place.dart';
import '../../../domain/models/property.dart';
import '../../../domain/models/property_filters.dart';
import '../common/app_button.dart';
import '../common/choice.dart';
import '../common/pressable.dart';
import 'filter_fields.dart';
import 'place_picker.dart';

/// Opens a sheet that covers most of a phone.
Future<T?> showAppSheet<T>(BuildContext context, {required WidgetBuilder builder}) {
  return showModalBottomSheet<T>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    backgroundColor: kPaper,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(kRadiusSheet)),
    ),
    clipBehavior: Clip.antiAlias,
    builder: (context) => FractionallySizedBox(heightFactor: 0.9, child: builder(context)),
  );
}

/// The heading of a sheet with a button to close it.
class SheetHeader extends StatelessWidget {
  const SheetHeader(this.title, {super.key});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(s16, s12, s8, s8),
      child: Row(
        children: [
          Expanded(child: Text(title, style: context.sectionText)),
          Pressable(
            onTap: () => Navigator.pop(context),
            label: context.localization.close,
            builder: (context, _) => const SizedBox.square(
              dimension: kTouchTarget,
              child: Icon(Icons.close, color: kNavy),
            ),
          ),
        ],
      ),
    );
  }
}

/// Chooses a place on a phone. Pops with the changed filters.
class PlaceSheet extends StatelessWidget {
  const PlaceSheet({super.key, required this.filters});

  final PropertyFilters filters;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SheetHeader(context.localization.place),
        Expanded(
          child: PlacePicker(
            cityId: filters.cityId,
            value: filters.near,
            onChosen: (id) => Navigator.pop(context, filters.copyWith(near: id, stops: 0)),
          ),
        ),
      ],
    );
  }
}

/// Every other filter on a phone. The button counts the homes before it is pressed.
class FilterSheet extends ConsumerStatefulWidget {
  const FilterSheet({super.key, required this.filters});

  final PropertyFilters filters;

  @override
  ConsumerState<FilterSheet> createState() => _FilterSheetState();
}

class _FilterSheetState extends ConsumerState<FilterSheet> {
  late PropertyFilters _filters = widget.filters;

  void _change(PropertyFilters filters) => setState(() => _filters = filters);

  @override
  Widget build(BuildContext context) {
    final words = context.localization;
    final city = ref.watch(cityProvider(_filters.cityId)).value;
    final map = ref.watch(cityMapProvider(_filters.cityId)).value;
    if (city == null || map == null) return const SizedBox.shrink();

    final homes = ref.watch(buildingMatchesProvider(_filters)).value?.totalHomes;
    return Column(
      children: [
        SheetHeader(words.filters),
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(s16, s8, s16, s24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: s24,
              children: [
                ChoiceBar<Deal>(
                  options: words.dealOptions,
                  value: _filters.deal,
                  onChanged: (deal) => _change(_filters.withDeal(deal)),
                ),
                if (map.placeOf(_filters.near)?.kind == PlaceKind.station)
                  StopsChoice(filters: _filters, onChanged: _change),
                ChoiceWrap<int?>(
                  legend: _filters.deal == Deal.rent ? words.budget_rent : words.budget_sale,
                  options: words.budgetOptions(_filters, city),
                  value: _filters.maxPrice,
                  onChanged: (price) => _change(_filters.copyWith(maxPrice: price)),
                ),
                ChoiceWrap<int?>(
                  legend: words.bedrooms,
                  options: words.bedroomOptions,
                  value: _filters.bedrooms,
                  onChanged: (count) => _change(_filters.copyWith(bedrooms: count)),
                ),
                ExtraFilterFields(
                  filters: _filters,
                  city: city,
                  hasTrains: map.hasTrains,
                  onChanged: _change,
                ),
                if (_filters.usedCount > 0)
                  TextLink(
                    words.clear_filters,
                    isUnderlined: true,
                    style: context.strongText,
                    onTap: () => _change(_filters.cleared()),
                  ),
              ],
            ),
          ),
        ),
        Container(
          padding: const EdgeInsets.all(s16),
          decoration: const BoxDecoration(
            border: Border(top: BorderSide(color: kRule)),
          ),
          child: AppButton(
            isWide: true,
            look: ButtonLook.bronze,
            label: switch (homes) {
              null => words.updating,
              0 => words.show_nearby,
              final homes => words.show_results(homes),
            },
            onPressed: () => Navigator.pop(context, _filters),
          ),
        ),
      ],
    );
  }
}
