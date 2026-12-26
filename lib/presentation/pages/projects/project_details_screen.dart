import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/constants/constant_sizes.dart';
import '../../../core/extensions/context_ex.dart';
import '../../../core/extensions/theme_ex.dart';
import '../../../core/providers/place_providers.dart';
import '../../../core/router/app_router.dart';
import '../../../core/utils/money.dart';
import '../../../domain/models/city.dart';
import '../../../domain/models/project.dart';
import '../../extensions/enquiry.dart';
import '../../extensions/property_text.dart';
import '../../view_models/property_view_model.dart';
import '../../widgets/common/breadcrumbs.dart';
import '../../widgets/common/page_parts.dart';
import '../../widgets/common/section_title.dart';
import '../../widgets/common/sliver_with_sidebar.dart';
import '../../widgets/layout/site_scaffold.dart';
import '../../widgets/page_not_found.dart';
import '../../widgets/project/project_card.dart';
import '../../widgets/project/project_price_panel.dart';
import '../../widgets/property/fact_panel.dart';
import '../../widgets/property/photo_mosaic.dart';
import '../../widgets/property/price_panel.dart';

class ProjectDetailsScreen extends ConsumerWidget {
  const ProjectDetailsScreen({super.key, required this.slug});

  static const double _panelWidth = 368;
  static const int _mostOthers = 3;

  final String slug;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final result = ref.watch(projectsProvider);
    final cities = ref.watch(citiesProvider);
    final projects = result.value;
    final project = projects?.where((project) => project.slug == slug).firstOrNull;
    if (projects != null && project == null) return const PageNotFound();

    final city = cities.value?.where((city) => city.id == project?.cityId).firstOrNull;
    if (projects == null || project == null || city == null) {
      final hasFailed = [result, cities].any((value) => value.hasError && !value.isLoading);
      return SiteScaffold(
        slivers: [
          SliverToBoxAdapter(
            child: Gutter(
              vertical: s48,
              child: hasFailed
                  ? Notice.failure(
                      context,
                      onRetry: () => ref
                        ..invalidate(projectsProvider)
                        ..invalidate(citiesProvider),
                    )
                  : const Skeleton(height: 480, radius: kRadiusSheet),
            ),
          ),
        ],
      );
    }

    final words = context.localization;
    final cityName = context.cityName(city);
    final others = projects.where((other) => other.cityId == city.id && other != project);
    final about = _About(project: project, city: city);

    return SiteScaffold(
      cityId: city.id,
      bottomBar: context.isDesktop
          ? null
          : PriceBar(
              price: words.project_from(formatMoney(project.priceFrom, city.currency)),
              onEnquire: () => enquireAboutProject(project, context.languageCode),
            ),
      slivers: [
        SliverToBoxAdapter(
          child: Breadcrumbs(
            steps: [
              (label: cityName, onTap: () => context.go(RoutePath.home(city.id))),
              (
                label: words.nav_projects,
                onTap: () => context.go(
                  RoutePath.withQuery(RoutePath.projects, {
                    if (city.id != City.firstId) 'city': city.id,
                  }),
                ),
              ),
            ],
            current: context.nameOf(project),
          ),
        ),
        SliverToBoxAdapter(child: PhotoMosaic(photos: project.photos)),
        SliverPadding(
          padding: EdgeInsets.fromLTRB(context.gutter, s28, context.gutter, s56),
          sliver: context.isDesktop
              ? SliverWithSidebar(
                  sidebarWidth: _panelWidth,
                  gap: s40,
                  stickyTop: s24,
                  sidebar: ProjectPricePanel(project: project, city: city),
                  sliver: SliverToBoxAdapter(child: about),
                )
              : SliverToBoxAdapter(child: about),
        ),
        if (others.isNotEmpty)
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.only(bottom: s56),
              child: CardSection(
                title: words.project_others(cityName),
                columns: _mostOthers,
                children: [
                  for (final other in others.take(_mostOthers)) ProjectCard(project: other),
                ],
              ),
            ),
          ),
      ],
    );
  }
}

class _About extends ConsumerWidget {
  const _About({required this.project, required this.city});

  final Project project;
  final City city;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final words = context.localization;
    final map = ref.watch(cityMapProvider(city.id)).value;
    final stations = map == null ? const <NearbyPlace>[] : nearestStations(map, project.position);
    final district = project.district;
    final text = project.aboutIn(context.languageCode);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Semantics(header: true, child: Text(context.nameOf(project), style: context.displayText)),
        const SizedBox(height: s6),
        Text(
          words.project_lead(
            words.project_kind(project.kind),
            'district',
            district == null ? context.cityName(city) : context.nameOf(district),
          ),
          style: context.titleText.muted,
        ),
        const SizedBox(height: s28),
        if (!context.isDesktop) ...[
          ProjectPricePanel(project: project, city: city),
          const SizedBox(height: s32),
        ],
        FactPanel(facts: words.projectFacts(project)),
        if (text.isNotEmpty) ...[
          const SizedBox(height: s48),
          SectionTitle(words.project_about),
          const SizedBox(height: s12),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 640),
            child: Text(text, style: context.bodyText),
          ),
        ],
        if (project.facilities.isNotEmpty) ...[
          const SizedBox(height: s48),
          SectionTitle(words.facilities),
          const SizedBox(height: s12),
          Wrap(
            spacing: s32,
            runSpacing: s8,
            children: [
              for (final facility in project.facilities)
                Text(words.facility(facility), style: context.bodyText),
            ],
          ),
        ],
        if (stations.isNotEmpty) ...[const SizedBox(height: s48), NearbyPlaces(stations: stations)],
      ],
    );
  }
}
