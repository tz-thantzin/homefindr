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
import '../../../domain/models/place.dart';
import '../../../domain/models/property_filters.dart';
import '../../view_models/home_view_model.dart';
import '../common/page_parts.dart';
import '../common/pressable.dart';
import '../common/property_photo_view.dart';
import '../common/section_title.dart';

/// The districts with the most homes, by photo.
class DistrictsSection extends ConsumerWidget {
  const DistrictsSection({super.key, required this.city});

  static const int _most = 15;

  final City city;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final deal = ref.watch(homeSearchProvider(city.id).select((filters) => filters.deal));
    final tiles = ref.watch(districtTilesProvider((cityId: city.id, deal: deal))).value ?? const [];
    if (tiles.isEmpty) return const SizedBox.shrink();

    return Gutter(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SectionTitle(context.localization.browse_districts),
          const SizedBox(height: s20),
          EvenGrid(
            columns: context.responsive(mobile: 2, tablet: 3, desktop: 5),
            children: [
              for (final tile in tiles.take(_most))
                _Tile(
                  tile: tile,
                  city: city,
                  onTap: () => context.go(
                    RoutePath.landing(
                      PropertyFilters(
                        cityId: city.id,
                        deal: deal,
                        near: Place.districtId(tile.district.id),
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

class _Tile extends StatelessWidget {
  const _Tile({required this.tile, required this.city, required this.onTap});

  final DistrictTile tile;
  final City city;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final words = context.localization;
    return Pressable(
      onTap: onTap,
      isLink: true,
      builder: (context, isHovered) => Panel(
        isHovered: isHovered,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            AspectRatio(aspectRatio: 3 / 2, child: PropertyPhotoView(tile.photo)),
            Padding(
              padding: const EdgeInsets.all(s12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    context.nameOf(tile.district),
                    style: context.strongText.copyWith(
                      decoration: isHovered ? TextDecoration.underline : null,
                      decorationColor: kBronze,
                      decorationThickness: 2,
                    ),
                  ),
                  Text(words.homes_count(tile.homes), style: context.smallText.muted),
                  Text(
                    words.from_price(formatMoney(tile.lowestPrice, city.currency)),
                    style: context.smallText.muted.tabular,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
