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
import '../../../domain/models/project.dart';
import '../../extensions/property_text.dart';
import '../common/page_parts.dart';
import '../common/pressable.dart';
import '../common/property_photo_view.dart';
import '../property/property_badges.dart';

class ProjectCard extends ConsumerWidget {
  const ProjectCard({super.key, required this.project});

  final Project project;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final city = ref.watch(cityProvider(project.cityId)).value;
    if (city == null) return const Skeleton(height: 420);

    final words = context.localization;
    final photo = project.photos.firstOrNull;
    final district = project.district;

    return Pressable(
      onTap: () => context.go(RoutePath.project(project.slug)),
      isLink: true,
      builder: (context, isHovered) => Panel(
        isHovered: isHovered,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            AspectRatio(
              aspectRatio: 4 / 3,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  PropertyPhotoView(photo, alt: photo?.altIn(context.languageCode) ?? ''),
                  Positioned(top: s12, left: s12, child: PaperBadge(words.readyOf(project))),
                ],
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(s16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    PriceText(words.project_from(formatMoney(project.priceFrom, city.currency))),
                    const SizedBox(height: s8),
                    Text(
                      context.nameOf(project),
                      style: context.strongText.copyWith(
                        fontSize: tx18,
                        decoration: isHovered ? TextDecoration.underline : null,
                        decorationColor: kBronze,
                        decorationThickness: 2,
                      ),
                    ),
                    Text(
                      district == null ? context.cityName(city) : context.nameOf(district),
                      style: context.bodyText.muted,
                    ),
                    const SizedBox(height: s12),
                    const Spacer(),
                    Wrap(
                      spacing: s16,
                      children: [
                        for (final fact in [
                          words.project_kind(project.kind),
                          ?words.bedroomsOf(project),
                          ?words.sizesOf(project),
                        ])
                          Text(fact, style: context.smallText),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
