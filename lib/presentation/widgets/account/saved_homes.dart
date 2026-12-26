import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/constants/constant_sizes.dart';
import '../../../core/extensions/context_ex.dart';
import '../../../core/extensions/theme_ex.dart';
import '../../../core/providers/favorite_provider.dart';
import '../common/async_view.dart';
import '../common/page_parts.dart';
import '../common/section_title.dart';
import '../property/property_card.dart';
import 'empty_section.dart';

/// The homes somebody pressed the heart on, with the price and status of today.
class SavedHomesSection extends ConsumerWidget {
  const SavedHomesSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final words = context.localization;
    return AsyncView(
      value: ref.watch(savedHomesProvider),
      onRetry: () => ref.invalidate(savedHomesProvider),
      placeholder: const Skeleton(height: 440),
      builder: (saved) {
        final (:homes, :hidden) = saved;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SectionTitle(words.nav_saved),
            if (hidden > 0) ...[
              const SizedBox(height: s8),
              Text(words.saved_homes_hidden(hidden), style: context.bodyText.muted),
            ],
            if (homes.isEmpty)
              EmptySection(words.saved_homes_empty)
            else ...[
              const SizedBox(height: s20),
              EvenGrid(
                columns: context.responsive(mobile: 1, tablet: 2, desktop: 4),
                children: [
                  for (final property in homes)
                    PropertyCard(key: ValueKey(property.id), property: property),
                ],
              ),
            ],
          ],
        );
      },
    );
  }
}
