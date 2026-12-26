import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/constants/constant_sizes.dart';
import '../../../core/extensions/context_ex.dart';
import '../../../core/extensions/theme_ex.dart';
import '../../../core/providers/place_providers.dart';
import '../../../core/router/app_router.dart';
import '../../../domain/models/city.dart';
import '../../../domain/models/project.dart';
import '../../../domain/models/project_filters.dart';
import '../../widgets/common/app_button.dart';
import '../../widgets/common/async_view.dart';
import '../../widgets/common/page_parts.dart';
import '../../widgets/common/section_title.dart';
import '../../widgets/layout/site_scaffold.dart';
import '../../widgets/project/project_card.dart';
import '../../widgets/project/project_filter_bar.dart';

/// The new projects of a city, and which other cities have some.
class ProjectsScreen extends ConsumerWidget {
  const ProjectsScreen({super.key, required this.filters});

  final ProjectFilters filters;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final words = context.localization;
    final columns = context.responsive(mobile: 1, tablet: 2, desktop: 3);

    return SiteScaffold(
      cityId: filters.cityId,
      slivers: [
        SliverToBoxAdapter(
          child: Gutter(
            vertical: s40,
            child: AsyncView(
              value: ref.watch(cityProvider(filters.cityId)),
              onRetry: () => ref.invalidate(citiesProvider),
              placeholder: const Skeleton(height: 440),
              builder: (city) => Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Semantics(
                    header: true,
                    child: Text(
                      words.projects_title(context.cityName(city)),
                      style: context.displayText,
                    ),
                  ),
                  const SizedBox(height: s8),
                  ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 640),
                    child: Text(words.projects_how, style: context.bodyText.muted),
                  ),
                  const SizedBox(height: s24),
                  AsyncView(
                    value: ref.watch(projectsProvider),
                    onRetry: () => ref.invalidate(projectsProvider),
                    placeholder: EvenGrid(
                      columns: columns,
                      children: [
                        for (var card = 0; card < columns; card++) const Skeleton(height: 440),
                      ],
                    ),
                    builder: (projects) => _Projects(
                      projects: projects,
                      filters: filters,
                      city: city,
                      columns: columns,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _Projects extends StatelessWidget {
  const _Projects({
    required this.projects,
    required this.filters,
    required this.city,
    required this.columns,
  });

  final List<Project> projects;
  final ProjectFilters filters;
  final City city;
  final int columns;

  @override
  Widget build(BuildContext context) {
    final words = context.localization;
    final hasAny = projects.any((project) => project.cityId == city.id);
    final found = projects.where(filters.matches).toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (hasAny) ...[
          ProjectFilterBar(
            filters: filters,
            onChanged: (filters) => context.go(RoutePath.projectsFor(filters)),
          ),
          const SizedBox(height: s24),
        ],
        if (found.isNotEmpty)
          EvenGrid(
            columns: columns,
            children: [
              for (final project in found) ProjectCard(key: ValueKey(project.id), project: project),
            ],
          )
        else
          Notice(
            title: hasAny
                ? words.projects_empty_search(context.cityName(city))
                : words.projects_empty(context.cityName(city)),
            actions: [
              if (hasAny)
                AppButton(
                  label: words.projects_clear,
                  onPressed: () =>
                      context.go(RoutePath.projectsFor(ProjectFilters(cityId: city.id))),
                ),
            ],
          ),
        _Elsewhere(
          cityIds: {
            for (final project in projects)
              if (project.cityId != city.id) project.cityId,
          },
        ),
      ],
    );
  }
}

/// The other cities with new projects.
class _Elsewhere extends ConsumerWidget {
  const _Elsewhere({required this.cityIds});

  final Set<String> cityIds;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cities = (ref.watch(citiesProvider).value ?? const <City>[]).where(
      (city) => cityIds.contains(city.id),
    );
    if (cities.isEmpty) return const SizedBox.shrink();

    return Padding(
      padding: const EdgeInsets.only(top: s56),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: s16,
        children: [
          SectionTitle(context.localization.projects_elsewhere),
          Wrap(
            spacing: s12,
            runSpacing: s12,
            children: [
              for (final city in cities)
                AppButton(
                  label: context.cityName(city),
                  look: ButtonLook.outline,
                  onPressed: () =>
                      context.go(RoutePath.projectsFor(ProjectFilters(cityId: city.id))),
                ),
            ],
          ),
        ],
      ),
    );
  }
}
