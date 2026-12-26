import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/constants/constant_colors.dart';
import '../../../core/constants/constant_sizes.dart';
import '../../../core/extensions/context_ex.dart';
import '../../../core/extensions/theme_ex.dart';
import '../../../core/providers/place_providers.dart';
import '../../../core/providers/property_providers.dart';
import '../../../core/router/app_router.dart';
import '../../../core/utils/money.dart';
import '../../../domain/models/building.dart';
import '../../../domain/models/city.dart';
import '../../../domain/models/property.dart';
import '../../../domain/models/property_filters.dart';
import '../../extensions/property_text.dart';
import '../../view_models/property_view_model.dart';
import '../../widgets/building/lift.dart';
import '../../widgets/building/unit_list.dart';
import '../../widgets/common/app_button.dart';
import '../../widgets/common/page_parts.dart';
import '../../widgets/common/section_title.dart';
import '../../widgets/layout/site_scaffold.dart';
import '../../widgets/page_not_found.dart';

/// One building: what it costs to live there, and a lift to every home in it.
class BuildingScreen extends ConsumerWidget {
  const BuildingScreen({super.key, required this.buildingId, this.askedFloor});

  final String buildingId;

  /// The floor in the address.
  final int? askedFloor;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final result = ref.watch(buildingProvider(buildingId));
    if (result.hasValue && result.value == null) return const PageNotFound();

    final building = result.value;
    final homes = ref.watch(buildingHomesProvider(buildingId));
    final cityResult = building == null ? null : ref.watch(cityProvider(building.cityId));
    final (city, units) = (cityResult?.value, homes.value);

    if (building == null || city == null || units == null) {
      final hasFailed = [
        result,
        homes,
        ?cityResult,
      ].any((value) => value.hasError && !value.isLoading);
      return SiteScaffold(
        slivers: [
          SliverToBoxAdapter(
            child: Gutter(
              vertical: s48,
              child: hasFailed
                  ? Notice.failure(
                      context,
                      onRetry: () => ref
                        ..invalidate(buildingProvider(buildingId))
                        ..invalidate(buildingHomesProvider(buildingId))
                        ..invalidate(citiesProvider),
                    )
                  : const Skeleton(height: 560, radius: kRadiusSheet),
            ),
          ),
        ],
      );
    }

    return SiteScaffold(
      cityId: city.id,
      slivers: [
        SliverToBoxAdapter(
          child: _Facts(building: building, homes: units, city: city),
        ),
        if (units.isNotEmpty)
          SliverToBoxAdapter(
            child: Lift(building: building, homes: units, askedFloor: askedFloor),
          ),
        SliverToBoxAdapter(
          child: Gutter(
            vertical: context.isDesktop ? s64 : s48,
            child: _AllHomes(building: building, homes: units, city: city),
          ),
        ),
      ],
    );
  }
}

/// The name, and in a few lines what it costs and what is there.
class _Facts extends StatelessWidget {
  const _Facts({required this.building, required this.homes, required this.city});

  final Building building;
  final List<Property> homes;
  final City city;

  /// From the cheapest to the dearest, or [none] when there is no home.
  String _pricesOf(BuildContext context, Deal deal, String none) {
    final prices = [
      for (final home in homes)
        if (home.deal == deal) home.price,
    ];
    if (prices.isEmpty) return none;
    final (from, to) = (prices.reduce(math.min), prices.reduce(math.max));
    String money(int amount) => formatMoney(amount, city.currency);
    return from == to ? money(from) : context.localization.price_range(money(from), money(to));
  }

  @override
  Widget build(BuildContext context) {
    final words = context.localization;
    final title = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Semantics(header: true, child: Text(context.nameOf(building), style: context.displayText)),
        const SizedBox(height: s16),
        Text(words.buildingLead(building, city), style: context.titleText.muted),
      ],
    );
    final facts = Column(
      children: [
        for (final (label, value, isStrong) in [
          (words.rent_range, _pricesOf(context, Deal.rent, words.none_to_rent), true),
          (words.sale_range, _pricesOf(context, Deal.sale, words.none_for_sale), true),
          if (words.shoppingCenterOf(building) case final center?)
            (words.nearest_shopping_center, center, false),
          if (building.facilities.isNotEmpty)
            (words.facilities, building.facilities.map(words.facility).join(', '), false),
        ])
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: s14),
            decoration: const BoxDecoration(
              border: Border(top: BorderSide(color: kRule)),
            ),
            child: Wrap(
              alignment: WrapAlignment.spaceBetween,
              spacing: s24,
              children: [
                Text(label, style: context.bodyText.muted),
                Text(value, style: (isStrong ? context.strongText : context.bodyText).tabular),
              ],
            ),
          ),
        const Divider(),
      ],
    );

    return Gutter(
      vertical: s40,
      child: context.isDesktop
          ? Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: s64,
              children: [
                Expanded(child: title),
                Expanded(child: facts),
              ],
            )
          : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: s32,
              children: [title, facts],
            ),
    );
  }
}

class _AllHomes extends StatelessWidget {
  const _AllHomes({required this.building, required this.homes, required this.city});

  final Building building;
  final List<Property> homes;
  final City city;

  @override
  Widget build(BuildContext context) {
    final words = context.localization;
    final around = words.nameAround(building, city);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionTitle(words.building_all_homes(homes.length)),
        if (homes.isNotEmpty) ...[
          const SizedBox(height: s28),
          UnitList(homes: homes, city: city),
        ] else ...[
          const SizedBox(height: s12),
          Text(words.building_empty(around), style: context.bodyText),
          const SizedBox(height: s28),
          AppButton(
            label: words.homes_nearby(building.whereKind, around),
            onPressed: () => context.go(
              RoutePath.landing(PropertyFilters(cityId: city.id, near: placeAround(building))),
            ),
          ),
        ],
      ],
    );
  }
}
