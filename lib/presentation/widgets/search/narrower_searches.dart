import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/constants/constant_colors.dart';
import '../../../core/constants/constant_sizes.dart';
import '../../../core/extensions/context_ex.dart';
import '../../../core/extensions/theme_ex.dart';
import '../../../core/providers/place_providers.dart';
import '../../../core/router/app_router.dart';
import '../../../core/utils/money.dart';
import '../../../domain/models/landing.dart';
import '../../../domain/models/property_filters.dart';
import '../common/page_parts.dart';
import '../common/pressable.dart';
import '../common/section_title.dart';

/// Links that narrow the current place by bedrooms or budget.
class NarrowerSearches extends ConsumerWidget {
  const NarrowerSearches({super.key, required this.filters});

  final PropertyFilters filters;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.localization;
    final city = ref.watch(cityProvider(filters.cityId)).value;
    final map = ref.watch(cityMapProvider(filters.cityId)).value;
    if (city == null || map == null) return const SizedBox.shrink();

    final place = map.placeOf(filters.near);
    return Column(
      children: [
        const Divider(),
        Gutter(
          vertical: s40,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SectionTitle(
                l10n.narrower_searches(
                  place == null ? context.cityName(city) : context.nameOf(place.name),
                ),
              ),
              const SizedBox(height: s12),
              EvenGrid(
                columns: context.responsive(mobile: 2, tablet: 3, desktop: 5),
                gap: 0,
                children: [
                  for (final search in narrowerSearches(filters, city.currency))
                    if (search != filters)
                      TextLink(
                        switch (search.bedrooms) {
                          final count? => l10n.narrower_bedrooms(count),
                          null => l10n.up_to(formatMoney(search.maxPrice!, city.currency)),
                        },
                        style: context.bodyText.muted,
                        hoverColor: kNavy,
                        onTap: () => context.go(RoutePath.landing(search)),
                      ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}
