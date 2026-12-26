import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/extensions/context_ex.dart';
import '../../../core/providers/property_providers.dart';
import '../../../core/router/app_router.dart';
import '../../../domain/models/property_filters.dart';
import '../../view_models/home_view_model.dart';
import '../common/async_view.dart';
import '../common/page_parts.dart';
import '../common/section_title.dart';
import '../property/property_card.dart';

/// The homes that agents confirmed last.
class LatestSection extends ConsumerWidget {
  const LatestSection({super.key, required this.cityId});

  final String cityId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final words = context.localization;
    final deal = ref.watch(homeSearchProvider(cityId).select((filters) => filters.deal));
    final everything = PropertyFilters(cityId: cityId, deal: deal);
    final provider = frontPropertiesProvider((cityId: cityId, deal: deal));
    final total = ref.watch(buildingMatchesProvider(everything)).value?.totalHomes;
    final columns = context.isDesktop ? 4 : 2;

    return AsyncView(
      value: ref.watch(provider),
      onRetry: () => ref.invalidate(provider),
      placeholder: CardSection(
        title: words.latest,
        columns: columns,
        children: [for (var card = 0; card < columns; card++) const Skeleton(height: 440)],
      ),
      builder: (front) => front.latest.isEmpty
          ? const SizedBox.shrink()
          : CardSection(
              title: words.latest,
              columns: columns,
              moreLabel: total == null ? null : words.see_all_homes(total),
              onMore: () => context.go(RoutePath.searchFor(everything)),
              children: [
                for (final property in front.latest)
                  PropertyCard(key: ValueKey(property.id), property: property),
              ],
            ),
    );
  }
}
