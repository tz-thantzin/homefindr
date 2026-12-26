import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/constants/constant_colors.dart';
import '../../../core/constants/constant_sizes.dart';
import '../../../core/extensions/context_ex.dart';
import '../../../core/extensions/theme_ex.dart';
import '../../../core/providers/place_providers.dart';
import '../../../core/providers/property_providers.dart';
import '../../../core/utils/money.dart';
import '../../../domain/models/city.dart';
import '../../../domain/models/place.dart';
import '../../../domain/models/property.dart';
import '../../../domain/models/property_filters.dart';
import '../../extensions/property_text.dart';
import '../common/app_glyph.dart';
import '../common/app_popover.dart';
import '../common/choice.dart';
import '../common/pressable.dart';
import '../common/select_field.dart';
import 'filter_fields.dart';
import 'filter_sheet.dart';
import 'place_picker.dart';
import 'save_search.dart';

/// Says in words what is searched for.
class SearchHeading extends ConsumerWidget {
  const SearchHeading({super.key, required this.filters, this.isLanding = false});

  final PropertyFilters filters;

  /// Puts the whole search into the heading, where another leaves some of it to the fields.
  final bool isLanding;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final words = context.localization;
    final city = ref.watch(cityProvider(filters.cityId)).value;
    final place = ref.watch(cityMapProvider(filters.cityId)).value?.placeOf(filters.near);
    return Container(
      width: double.infinity,
      color: kPaper,
      padding: EdgeInsets.fromLTRB(context.gutter, s20, context.gutter, s8),
      child: Semantics(
        header: true,
        child: Text(switch (city) {
          null => '',
          final city when isLanding => words.landingHeadingOf(filters, city, place),
          final city => words.headingOf(filters, city, place),
        }, style: context.sectionText),
      ),
    );
  }
}

/// How many homes there are, and everything that changes it.
class FilterBar extends ConsumerWidget {
  const FilterBar({super.key, required this.filters, required this.onChanged});

  final PropertyFilters filters;
  final FiltersChanged onChanged;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final city = ref.watch(cityProvider(filters.cityId)).value;
    final map = ref.watch(cityMapProvider(filters.cityId)).value;
    if (city == null || map == null) return const SizedBox(height: 124);

    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        color: kPaper,
        border: Border(bottom: BorderSide(color: kRule)),
      ),
      padding: EdgeInsets.symmetric(horizontal: context.gutter, vertical: s12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (context.isMobile)
            _PhoneFields(filters: filters, city: city, map: map, onChanged: onChanged)
          else
            _WideFields(filters: filters, city: city, map: map, onChanged: onChanged),
          const SizedBox(height: s12),
          SizedBox(
            width: double.infinity,
            child: _CountAndSort(filters: filters, onChanged: onChanged),
          ),
          if (filters.extras.isNotEmpty) ...[
            const SizedBox(height: s8),
            _UsedFilters(filters: filters, onChanged: onChanged),
          ],
        ],
      ),
    );
  }
}

class _WideFields extends StatelessWidget {
  const _WideFields({
    required this.filters,
    required this.city,
    required this.map,
    required this.onChanged,
  });

  final PropertyFilters filters;
  final City city;
  final CityMap map;
  final FiltersChanged onChanged;

  @override
  Widget build(BuildContext context) {
    final words = context.localization;
    final maxPrice = filters.maxPrice;
    final bedrooms = filters.bedrooms;
    final extras = filters.extras.length;

    return ConstrainedBox(
      // On a desktop each field is as wide as its number says.
      constraints: const BoxConstraints(maxWidth: 176 + 320 + 192 + 160 + 144 + s10 * 4),
      child: Row(
        spacing: s10,
        children: [
          SizedBox(
            width: 176,
            child: ChoiceBar<Deal>(
              options: words.dealOptions,
              value: filters.deal,
              onChanged: (deal) => onChanged(filters.withDeal(deal)),
            ),
          ),
          Expanded(
            // A tablet has no room to spare, and the names of places are cut short best.
            flex: context.isDesktop ? 320 : 200,
            child: PlaceField(filters: filters, onChanged: onChanged, isInFrame: true),
          ),
          Expanded(
            flex: 192,
            child: _MenuField<int?>(
              caption: words.budget,
              text: maxPrice == null
                  ? words.any_price
                  : words.up_to(formatShortMoney(maxPrice, city.currency)),
              options: words.budgetOptions(filters, city),
              value: maxPrice,
              onChanged: (price) => onChanged(filters.copyWith(maxPrice: price)),
            ),
          ),
          Expanded(
            flex: 160,
            child: _MenuField<int?>(
              caption: words.bedrooms,
              text: bedrooms == null ? words.any : words.bedrooms_option(bedrooms),
              options: words.bedroomOptions,
              value: bedrooms,
              onChanged: (count) => onChanged(filters.copyWith(bedrooms: count)),
            ),
          ),
          Expanded(
            flex: 144,
            child: AppPopover(
              width: 440,
              maxHeight: 520,
              padding: EdgeInsets.zero,
              anchorBuilder: (context, toggle) => FieldButton(
                caption: words.more_filters,
                text: words.more_used(extras),
                isUsed: extras > 0,
                onTap: toggle,
              ),
              panelBuilder: (context, close) => SingleChildScrollView(
                padding: const EdgeInsets.all(s20),
                child: ExtraFilterFields(
                  filters: filters,
                  city: city,
                  hasTrains: map.hasTrains,
                  onChanged: onChanged,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// A framed field with a list of options under it.
class _MenuField<T> extends StatelessWidget {
  const _MenuField({
    required this.caption,
    required this.text,
    required this.options,
    required this.value,
    required this.onChanged,
  });

  final String caption;
  final String text;
  final List<Option<T>> options;
  final T value;
  final ValueChanged<T> onChanged;

  @override
  Widget build(BuildContext context) {
    return AppPopover(
      width: 240,
      padding: const EdgeInsets.symmetric(vertical: s8),
      anchorBuilder: (context, toggle) =>
          FieldButton(caption: caption, text: text, isUsed: value != null, onTap: toggle),
      panelBuilder: (context, close) => OptionList<T>(
        options: options,
        value: value,
        onChosen: (value) {
          close();
          onChanged(value);
        },
      ),
    );
  }
}

/// A phone keeps the place in view and the rest behind one button.
class _PhoneFields extends StatelessWidget {
  const _PhoneFields({
    required this.filters,
    required this.city,
    required this.map,
    required this.onChanged,
  });

  final PropertyFilters filters;
  final City city;
  final CityMap map;
  final FiltersChanged onChanged;

  Future<void> _open(BuildContext context, Widget sheet) async {
    final changed = await showAppSheet<PropertyFilters>(context, builder: (_) => sheet);
    if (changed != null && changed != filters) onChanged(changed);
  }

  @override
  Widget build(BuildContext context) {
    final words = context.localization;
    final place = map.placeOf(filters.near);
    return Row(
      spacing: s10,
      children: [
        Expanded(
          flex: 19,
          child: FieldButton(
            caption: words.place,
            text: switch (place) {
              null => words.anywhere(context.cityName(city)),
              final place when filters.stops > 0 => words.place_with_stops(
                context.nameOf(place.name),
                filters.stops,
              ),
              final place => words.placeLabel(place),
            },
            isUsed: place != null,
            onTap: () => _open(context, PlaceSheet(filters: filters)),
          ),
        ),
        Expanded(
          flex: 10,
          child: FieldButton(
            caption: words.filters,
            text: words.more_used(filters.usedCount),
            isUsed: filters.usedCount > 0,
            onTap: () => _open(context, FilterSheet(filters: filters)),
          ),
        ),
      ],
    );
  }
}

class _CountAndSort extends ConsumerWidget {
  const _CountAndSort({required this.filters, required this.onChanged});

  final PropertyFilters filters;
  final FiltersChanged onChanged;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final words = context.localization;
    final homes = ref.watch(buildingMatchesProvider(filters)).value?.totalHomes;
    return Wrap(
      alignment: WrapAlignment.spaceBetween,
      crossAxisAlignment: WrapCrossAlignment.center,
      spacing: s16,
      children: [
        Semantics(
          liveRegion: true,
          child: Text(
            homes == null ? words.updating : words.homes_found(homes),
            style: context.strongText.tabular,
          ),
        ),
        Wrap(
          spacing: s24,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            SaveSearch(filters: filters),
            _SortMenu(filters: filters, onChanged: onChanged),
          ],
        ),
      ],
    );
  }
}

class _SortMenu extends StatelessWidget {
  const _SortMenu({required this.filters, required this.onChanged});

  final PropertyFilters filters;
  final FiltersChanged onChanged;

  @override
  Widget build(BuildContext context) {
    final words = context.localization;
    return AppPopover(
      width: 260,
      padding: const EdgeInsets.symmetric(vertical: s8),
      anchorBuilder: (context, toggle) => Pressable(
        onTap: toggle,
        builder: (context, _) => SizedBox(
          height: kTouchTarget,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            spacing: s8,
            children: [
              if (!context.isMobile) Text(words.sort_by, style: context.smallText),
              Text(words.sortName(filters.sort), style: context.smallStrongText),
              const GlyphIcon(AppGlyph.chevron, height: s6),
            ],
          ),
        ),
      ),
      panelBuilder: (context, close) => OptionList<PropertySort>(
        options: [
          for (final sort in PropertySort.values) (value: sort, label: words.sortName(sort)),
        ],
        value: filters.sort,
        onChosen: (sort) {
          close();
          onChanged(filters.copyWith(sort: sort));
        },
      ),
    );
  }
}

/// The filters nobody can see in the bar, each with a way to take it off.
class _UsedFilters extends StatelessWidget {
  const _UsedFilters({required this.filters, required this.onChanged});

  final PropertyFilters filters;
  final FiltersChanged onChanged;

  @override
  Widget build(BuildContext context) {
    final words = context.localization;
    return Wrap(
      spacing: s8,
      runSpacing: s8,
      children: [
        for (final MapEntry(key: extra, :value) in filters.extras.entries)
          Pressable(
            onTap: () => onChanged(filters.withExtra(extra, null)),
            label: words.remove_filter(words.extraValue(extra, value)),
            builder: (context, isHovered) => ExcludeSemantics(
              child: Container(
                constraints: const BoxConstraints(minHeight: kTouchTarget),
                padding: const EdgeInsets.symmetric(horizontal: s14),
                decoration: BoxDecoration(
                  color: isHovered ? kRule : kLinen,
                  borderRadius: BorderRadius.circular(kRadiusControl),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  spacing: s8,
                  children: [
                    Flexible(child: Text(words.extraValue(extra, value), style: context.smallText)),
                    const Icon(Icons.close, size: s16, color: kNavy),
                  ],
                ),
              ),
            ),
          ),
        TextLink(
          words.clear_filters,
          isUnderlined: true,
          style: context.smallText,
          onTap: () => onChanged(filters.cleared()),
        ),
      ],
    );
  }
}
