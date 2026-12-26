import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/constants/constant_colors.dart';
import '../../../core/constants/constant_sizes.dart';
import '../../../core/extensions/context_ex.dart';
import '../../../core/extensions/theme_ex.dart';
import '../../../core/router/app_router.dart';
import '../../../core/utils/money.dart';
import '../../../domain/models/city.dart';
import '../../../domain/models/landing.dart';
import '../../../domain/models/property_filters.dart';
import '../../view_models/home_view_model.dart';
import '../common/page_parts.dart';
import '../common/pressable.dart';
import '../common/section_title.dart';

typedef _Search = ({String label, PropertyFilters filters});

/// Searches that many people make, one press away.
class PopularSearchesSection extends ConsumerWidget {
  const PopularSearchesSection({super.key, required this.city});

  final City city;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final words = context.localization;
    final deal = ref.watch(homeSearchProvider(city.id).select((filters) => filters.deal));
    final places = ref.watch(popularPlacesProvider((cityId: city.id, deal: deal))).value;
    if (places == null || places.isEmpty) return const SizedBox.shrink();

    final everything = PropertyFilters(cityId: city.id, deal: deal);
    final narrower = narrowerSearches(everything, city.currency);
    final columns = [
      _Searches(
        title: places.first.line == null ? words.by_district : words.by_station,
        searches: [
          for (final place in places)
            (label: context.nameOf(place.name), filters: everything.copyWith(near: place.id)),
        ],
      ),
      _Searches(
        title: words.by_budget,
        searches: [
          for (final search in narrower)
            if (search.maxPrice case final price?)
              (label: words.up_to(formatMoney(price, city.currency)), filters: search),
        ],
      ),
      _Searches(
        title: words.by_bedrooms,
        searches: [
          for (final search in narrower)
            if (search.bedrooms case final count?)
              (label: words.bedrooms_option(count), filters: search),
        ],
      ),
    ];

    return Gutter(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SectionTitle(words.popular_searches),
          const SizedBox(height: s20),
          if (context.isMobile)
            Column(spacing: s24, children: columns)
          else
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: s40,
              children: [for (final column in columns) Expanded(child: column)],
            ),
        ],
      ),
    );
  }
}

class _Searches extends StatelessWidget {
  const _Searches({required this.title, required this.searches});

  final String title;
  final List<_Search> searches;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: s8,
      children: [
        Text(title, style: context.strongText),
        const Divider(color: kRule),
        EvenGrid(
          columns: 2,
          gap: 0,
          children: [
            for (final (:label, :filters) in searches)
              TextLink(
                label,
                style: context.bodyText.muted,
                hoverColor: kNavy,
                onTap: () => context.go(RoutePath.landing(filters)),
              ),
          ],
        ),
      ],
    );
  }
}
