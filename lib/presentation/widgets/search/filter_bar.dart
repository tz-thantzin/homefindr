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

/// Page heading that describes the current search.
class SearchHeading extends ConsumerWidget {
  const SearchHeading({super.key, required this.filters, this.isLanding = false});

  final PropertyFilters filters;

  /// Landing pages put every filter in the heading, regular searches only the main ones.
  final bool isLanding;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.localization;
    final city = ref.watch(cityProvider(filters.cityId)).value;
    final place = ref.watch(cityMapProvider(filters.cityId)).value?.placeOf(filters.near);
    final title = switch (city) {
      null => '',
      final city when isLanding => l10n.landingHeadingOf(filters, city, place),
      final city => l10n.headingOf(filters, city, place),
    };
    return Container(
      width: double.infinity,
      color: kPaper,
      padding: EdgeInsets.fromLTRB(context.gutter, s20, context.gutter, s8),
      child: Semantics(header: true, child: Text(title, style: context.sectionText)),
    );
  }
}

/// Filter controls, result count and sorting.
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
            _MobileFields(filters: filters, city: city, map: map, onChanged: onChanged)
          else
            _WideFields(filters: filters, city: city, map: map, onChanged: onChanged),
          const SizedBox(height: s12),
          SizedBox(
            width: double.infinity,
            child: _CountAndSort(filters: filters, onChanged: onChanged),
          ),
          if (filters.extras.isNotEmpty) ...[
            const SizedBox(height: s8),
            _ActiveFilters(filters: filters, onChanged: onChanged),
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
    final l10n = context.localization;
    final maxPrice = filters.maxPrice;
    final extras = filters.extras.length;

    return ConstrainedBox(
      // Sum of the desktop field widths below, plus the gaps.
      constraints: const BoxConstraints(maxWidth: 176 + 320 + 192 + 160 + 144 + s10 * 4),
      child: Row(
        spacing: s10,
        children: [
          SizedBox(
            width: 176,
            child: ChoiceBar<Deal>(
              options: l10n.dealOptions,
              value: filters.deal,
              onChanged: (deal) => onChanged(filters.withDeal(deal)),
            ),
          ),
          Expanded(
            // Tight on tablets. Place names truncate best, so they give up the space.
            flex: context.isDesktop ? 320 : 200,
            child: PlaceField(filters: filters, onChanged: onChanged, isInFrame: true),
          ),
          Expanded(
            flex: 192,
            child: MenuField<int?>(
              caption: l10n.budget,
              text: maxPrice == null
                  ? l10n.any_price
                  : l10n.up_to(formatShortMoney(maxPrice, city.currency)),
              options: l10n.budgetOptions(filters, city),
              value: maxPrice,
              onChanged: (price) => onChanged(filters.copyWith(maxPrice: price)),
            ),
          ),
          Expanded(
            flex: 160,
            child: MenuField<int?>(
              caption: l10n.bedrooms,
              options: l10n.bedroomOptions,
              value: filters.bedrooms,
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
                caption: l10n.more_filters,
                text: l10n.more_used(extras),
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

/// Place button plus a single button for all other filters.
class _MobileFields extends StatelessWidget {
  const _MobileFields({
    required this.filters,
    required this.city,
    required this.map,
    required this.onChanged,
  });

  final PropertyFilters filters;
  final City city;
  final CityMap map;
  final FiltersChanged onChanged;

  Future<void> _openSheet(BuildContext context, Widget sheet) async {
    final changed = await showAppSheet<PropertyFilters>(context, builder: (_) => sheet);
    if (changed != null && changed != filters) onChanged(changed);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.localization;
    final place = map.placeOf(filters.near);
    return Row(
      spacing: s10,
      children: [
        Expanded(
          flex: 19,
          child: FieldButton(
            caption: l10n.place,
            text: switch (place) {
              null => l10n.anywhere(context.cityName(city)),
              final place when filters.stops > 0 => l10n.place_with_stops(
                context.nameOf(place.name),
                filters.stops,
              ),
              final place => l10n.placeLabel(place),
            },
            isUsed: place != null,
            onTap: () => _openSheet(context, PlaceSheet(filters: filters)),
          ),
        ),
        Expanded(
          flex: 10,
          child: FieldButton(
            caption: l10n.filters,
            text: l10n.more_used(filters.usedCount),
            isUsed: filters.usedCount > 0,
            onTap: () => _openSheet(context, FilterSheet(filters: filters)),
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
    final l10n = context.localization;
    final homes = ref.watch(buildingMatchesProvider(filters)).value?.totalHomes;
    return Wrap(
      alignment: WrapAlignment.spaceBetween,
      crossAxisAlignment: WrapCrossAlignment.center,
      spacing: s16,
      children: [
        Semantics(
          liveRegion: true,
          child: Text(
            homes == null ? l10n.updating : l10n.homes_found(homes),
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
    final l10n = context.localization;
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
              if (!context.isMobile) Text(l10n.sort_by, style: context.smallText),
              Text(l10n.sortName(filters.sort), style: context.smallStrongText),
              const GlyphIcon(AppGlyph.chevron, height: s6),
            ],
          ),
        ),
      ),
      panelBuilder: (context, close) => OptionList<PropertySort>(
        options: [
          for (final sort in PropertySort.values) (value: sort, label: l10n.sortName(sort)),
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

/// Removable chips for filters that aren't visible in the bar.
class _ActiveFilters extends StatelessWidget {
  const _ActiveFilters({required this.filters, required this.onChanged});

  final PropertyFilters filters;
  final FiltersChanged onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = context.localization;
    return Wrap(
      spacing: s8,
      runSpacing: s8,
      children: [
        for (final MapEntry(key: extra, :value) in filters.extras.entries)
          Pressable(
            onTap: () => onChanged(filters.withExtra(extra, null)),
            label: l10n.remove_filter(l10n.extraValue(extra, value)),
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
                    Flexible(child: Text(l10n.extraValue(extra, value), style: context.smallText)),
                    const Icon(Icons.close, size: s16, color: kNavy),
                  ],
                ),
              ),
            ),
          ),
        TextLink(
          l10n.clear_filters,
          isUnderlined: true,
          style: context.smallText,
          onTap: () => onChanged(filters.cleared()),
        ),
      ],
    );
  }
}
