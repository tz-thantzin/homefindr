import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/constants/constant_colors.dart';
import '../../../core/constants/constant_sizes.dart';
import '../../../core/extensions/context_ex.dart';
import '../../../core/extensions/theme_ex.dart';
import '../../../core/providers/place_providers.dart';
import '../../../core/providers/visitor_providers.dart';
import '../../../core/router/app_router.dart';
import '../../../domain/models/saved_search.dart';
import '../../extensions/property_text.dart';
import '../common/async_view.dart';
import '../common/page_parts.dart';
import '../common/pressable.dart';
import '../common/section_title.dart';
import '../common/tick_box.dart';
import 'empty_section.dart';

/// Saved searches with their email alert settings.
class SavedSearchesSection extends ConsumerWidget {
  const SavedSearchesSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.localization;
    return AsyncView(
      value: ref.watch(savedSearchesProvider),
      onRetry: () => ref.invalidate(savedSearchesProvider),
      placeholder: const Skeleton(height: 160),
      builder: (searches) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SectionTitle(l10n.saved_searches),
          if (searches.isEmpty)
            EmptySection(l10n.saved_searches_empty)
          else ...[
            const SizedBox(height: s20),
            Column(
              spacing: s12,
              children: [
                for (final search in searches) _SavedSearchTile(key: ValueKey(search.id), search),
              ],
            ),
          ],
        ],
      ),
    );
  }
}

class _SavedSearchTile extends ConsumerWidget {
  const _SavedSearchTile(this.search, {super.key});

  final SavedSearch search;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.localization;
    final filters = search.filters;
    final city = ref.watch(cityProvider(filters.cityId)).value;
    final map = ref.watch(cityMapProvider(filters.cityId)).value;
    if (city == null || map == null) return const Skeleton(height: 96);

    final title = l10n.headingOf(filters, city, map.placeOf(filters.near));
    final details = l10n.detailsOf(filters, city);
    final notifier = ref.read(savedSearchesProvider.notifier);

    final about = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextLink(
          title,
          style: context.strongText.copyWith(fontSize: tx18),
          onTap: () => context.go(RoutePath.searchFor(filters)),
        ),
        if (details.isNotEmpty)
          Wrap(
            spacing: s20,
            children: [for (final detail in details) Text(detail, style: context.bodyText.muted)],
          ),
      ],
    );
    final actions = Wrap(
      spacing: s24,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        TickBox(
          label: l10n.email_new_homes,
          isTicked: search.emailsAlerts,
          onChanged: (isWanted) => notifier.setAlerts(search, emailsAlerts: isWanted),
        ),
        Semantics(
          label: l10n.remove_named(title),
          excludeSemantics: true,
          child: TextLink(
            l10n.remove,
            isUnderlined: true,
            style: context.bodyText,
            hoverColor: kNavy,
            onTap: () => notifier.remove(search),
          ),
        ),
      ],
    );

    return Panel(
      padding: const EdgeInsets.all(s16),
      child: context.isMobile
          ? Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: s8,
              children: [about, actions],
            )
          : Row(
              spacing: s32,
              children: [
                Expanded(child: about),
                actions,
              ],
            ),
    );
  }
}
