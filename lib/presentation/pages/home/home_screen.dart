import 'dart:ui' show clampDouble;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/constants/constant_colors.dart';
import '../../../core/constants/constant_sizes.dart';
import '../../../core/extensions/context_ex.dart';
import '../../../core/providers/place_providers.dart';
import '../../../domain/models/city.dart';
import '../../../domain/models/property.dart';
import '../../../domain/models/site_settings.dart';
import '../../view_models/home_view_model.dart';
import '../../widgets/common/async_view.dart';
import '../../widgets/common/page_parts.dart';
import '../../widgets/home/buildings_section.dart';
import '../../widgets/home/commute_section.dart';
import '../../widgets/home/districts_section.dart';
import '../../widgets/home/featured_property.dart';
import '../../widgets/home/home_search_card.dart';
import '../../widgets/home/latest_section.dart';
import '../../widgets/home/popular_searches_section.dart';
import '../../widgets/home/projects_section.dart';
import '../../widgets/layout/site_scaffold.dart';

/// The front page of a city.
class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key, required this.cityId});

  final String cityId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings = ref.watch(siteSettingsProvider).value ?? const SiteSettings();
    // Asked for together with the city instead of after it, so that the page fills sooner.
    ref.watch(frontPropertiesProvider((cityId: cityId, deal: Deal.rent)).select((_) => null));

    return SiteScaffold(
      cityId: cityId,
      slivers: [
        SliverToBoxAdapter(
          child: AsyncView(
            value: ref.watch(cityProvider(cityId)),
            onRetry: () => ref.invalidate(citiesProvider),
            placeholder: const SizedBox(height: 640),
            builder: (city) {
              // The team can switch each of these off. The names are those of the API.
              final sections = [
                if (settings.shows('latest')) LatestSection(cityId: city.id),
                if (settings.shows('projects')) ProjectsSection(city: city),
                if (settings.shows('districts')) DistrictsSection(city: city),
                if (settings.shows('trains')) CommuteSection(cityId: city.id),
                if (settings.shows('buildings')) BuildingsSection(city: city),
                if (settings.shows('searches')) PopularSearchesSection(city: city),
              ];
              return Column(
                children: [
                  _Opening(city: city),
                  for (final section in sections)
                    Padding(
                      padding: EdgeInsets.only(top: context.isDesktop ? s70 : s56),
                      child: section,
                    ),
                  const SizedBox(height: s64),
                ],
              );
            },
          ),
        ),
      ],
    );
  }
}

/// A photo of a real home, with the search on its lower edge.
class _Opening extends ConsumerWidget {
  const _Opening({required this.city});

  final City city;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final deal = ref.watch(homeSearchProvider(city.id).select((filters) => filters.deal));
    final front = ref.watch(frontPropertiesProvider((cityId: city.id, deal: deal)));
    final featured = front.value?.featured ?? const [];
    final height = context.isMobile ? 352.0 : clampDouble(context.screenHeight * 0.58, 416, 544);
    final overlap = context.isMobile ? s64 : s80;
    final hasPhoto = featured.isNotEmpty || front.isLoading;

    return Stack(
      children: [
        if (hasPhoto)
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            height: height,
            child: featured.isEmpty
                ? const ColoredBox(color: kLinen)
                : FeaturedProperty(
                    key: ValueKey(deal),
                    properties: featured,
                    city: city,
                    bottomInset: overlap,
                  ),
          ),
        Padding(
          padding: EdgeInsets.only(top: hasPhoto ? height - overlap : s40),
          child: Gutter(child: HomeSearchCard(city: city)),
        ),
      ],
    );
  }
}
