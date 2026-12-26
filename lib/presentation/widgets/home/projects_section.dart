import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/extensions/context_ex.dart';
import '../../../core/providers/place_providers.dart';
import '../../../core/router/app_router.dart';
import '../../../domain/models/city.dart';
import '../common/section_title.dart';
import '../project/project_card.dart';

/// The newest projects of a city, or nothing where there are none.
class ProjectsSection extends ConsumerWidget {
  const ProjectsSection({super.key, required this.city});

  static const int _most = 3;

  final City city;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final projects = ref.watch(projectsProvider).value ?? const [];
    final here = projects.where((project) => project.cityId == city.id).toList();
    if (here.isEmpty) return const SizedBox.shrink();

    final words = context.localization;
    return CardSection(
      title: words.projects_title(context.cityName(city)),
      columns: _most,
      moreLabel: words.see_all_projects(here.length),
      onMore: () => context.go(
        RoutePath.withQuery(RoutePath.projects, {if (city.id != City.firstId) 'city': city.id}),
      ),
      children: [for (final project in here.take(_most)) ProjectCard(project: project)],
    );
  }
}
