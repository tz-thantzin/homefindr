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
import '../../extensions/property_text.dart';
import '../../view_models/home_view_model.dart';
import '../common/page_parts.dart';
import '../common/pressable.dart';
import '../common/section_title.dart';
import '../property/building_elevation.dart';

/// The buildings with the most homes, each drawn with its own number of floors.
class BuildingsSection extends ConsumerWidget {
  const BuildingsSection({super.key, required this.city});

  final City city;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final buildings = ref.watch(busiestBuildingsProvider(city.id)).value ?? const [];
    if (buildings.isEmpty) return const SizedBox.shrink();

    return Gutter(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SectionTitle(context.localization.busiest_buildings),
          const SizedBox(height: s20),
          EvenGrid(
            columns: context.responsive(mobile: 1, tablet: 2, desktop: 3),
            children: [for (final busy in buildings) _BuildingCard(busy: busy, city: city)],
          ),
        ],
      ),
    );
  }
}

class _BuildingCard extends StatelessWidget {
  const _BuildingCard({required this.busy, required this.city});

  final BusyBuilding busy;
  final City city;

  @override
  Widget build(BuildContext context) {
    final words = context.localization;
    final (:building, :homes, :lowestRent) = busy;

    return Pressable(
      onTap: () => context.go(RoutePath.building(building.id)),
      isLink: true,
      builder: (context, isHovered) => Panel(
        isHovered: isHovered,
        child: IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(
                width: 112,
                color: kLinen,
                child: Stack(
                  children: [
                    Positioned.fill(
                      top: s16,
                      left: s16,
                      right: s16,
                      child: BuildingElevation(building: building),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(s16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        context.nameOf(building),
                        style: context.strongText.copyWith(
                          fontSize: tx18,
                          decoration: isHovered ? TextDecoration.underline : null,
                          decorationColor: kBronze,
                          decorationThickness: 2,
                        ),
                      ),
                      Text(
                        words.building_place(
                          building.floors,
                          building.whereKind,
                          words.nameAround(building, city),
                        ),
                        style: context.smallText.muted,
                      ),
                      const SizedBox(height: s24),
                      const Spacer(),
                      Text(words.homes_count(homes), style: context.bodyText),
                      if (lowestRent != null)
                        Text(
                          words.building_from(formatMoney(lowestRent, city.currency)),
                          style: context.strongText.tabular,
                        ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
