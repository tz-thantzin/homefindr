import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/constants/constant_colors.dart';
import '../../../core/constants/constant_sizes.dart';
import '../../../core/extensions/context_ex.dart';
import '../../../core/extensions/theme_ex.dart';
import '../../../core/providers/compare_provider.dart';
import '../../../core/providers/place_providers.dart';
import '../../../core/router/app_router.dart';
import '../../../domain/models/property.dart';
import '../../extensions/property_text.dart';
import '../../view_models/compare_view_model.dart';
import '../../widgets/common/app_button.dart';
import '../../widgets/common/app_glyph.dart';
import '../../widgets/common/async_view.dart';
import '../../widgets/common/page_parts.dart';
import '../../widgets/common/pressable.dart';
import '../../widgets/common/property_photo_view.dart';
import '../../widgets/common/section_title.dart';
import '../../widgets/layout/site_scaffold.dart';
import '../../widgets/property/property_badges.dart';

/// Up to three homes side by side. The address names them, so a comparison can be shared.
class CompareScreen extends ConsumerWidget {
  const CompareScreen({super.key, required this.slugs});

  final List<String> slugs;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final words = context.localization;
    if (slugs.isEmpty) return const SiteScaffold(slivers: [SliverToBoxAdapter(child: _Empty())]);

    final provider = comparisonProvider(slugs.join(','));
    return SiteScaffold(
      slivers: [
        SliverToBoxAdapter(
          child: AsyncView(
            value: ref.watch(provider),
            onRetry: () => ref
              ..invalidate(citiesProvider)
              ..invalidate(provider),
            placeholder: const Gutter(vertical: s40, child: Skeleton(height: 640)),
            builder: (homes) => homes.isEmpty
                ? const _Empty()
                : Padding(
                    padding: const EdgeInsets.symmetric(vertical: s40),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      spacing: s28,
                      children: [
                        Gutter(child: SectionTitle(words.compare_title)),
                        _CompareTable(homes: homes),
                      ],
                    ),
                  ),
          ),
        ),
      ],
    );
  }
}

class _Empty extends StatelessWidget {
  const _Empty();

  @override
  Widget build(BuildContext context) {
    final words = context.localization;
    return Gutter(
      vertical: s56,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Semantics(header: true, child: Text(words.compare_title, style: context.displayText)),
          const SizedBox(height: s16),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 440),
            child: Text(words.compare_empty, style: context.titleText),
          ),
          const SizedBox(height: s32),
          AppButton(label: words.find_homes, onPressed: () => context.go(RoutePath.rent)),
        ],
      ),
    );
  }
}

/// Fills the page, and scrolls sideways where the homes do not fit beside each other.
class _CompareTable extends ConsumerWidget {
  const _CompareTable({required this.homes});

  final List<ComparedProperty> homes;

  void _remove(BuildContext context, WidgetRef ref, Property property) {
    ref.read(comparedHomesProvider.notifier).remove(property.slug);
    context.go(
      RoutePath.comparison([
        for (final home in homes)
          if (home.property.slug != property.slug) home.property.slug,
      ]),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final words = context.localization;
    final labelWidth = context.isMobile ? 112.0 : 192.0;
    final room = context.screenWidth - context.gutter * 2 - labelWidth;
    final columnWidth = context.isMobile ? 176.0 : room / homes.length;

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: EdgeInsets.symmetric(horizontal: context.gutter),
      child: Table(
        columnWidths: {0: FixedColumnWidth(labelWidth)},
        defaultColumnWidth: FixedColumnWidth(columnWidth),
        children: [
          TableRow(
            children: [
              const SizedBox.shrink(),
              for (final home in homes)
                _ComparedHead(home: home, onRemove: () => _remove(context, ref, home.property)),
            ],
          ),
          for (final (:label, :cells) in compareRows(homes, words))
            TableRow(
              decoration: const BoxDecoration(
                border: Border(top: BorderSide(color: kRule)),
              ),
              children: [
                Padding(
                  padding: const EdgeInsets.only(top: s14, bottom: s14, right: s12),
                  child: Text(label, style: context.bodyText.muted),
                ),
                for (final cell in cells) _Cell(cell),
              ],
            ),
        ],
      ),
    );
  }
}

class _Cell extends StatelessWidget {
  const _Cell(this.cell);

  final CompareCell cell;

  @override
  Widget build(BuildContext context) {
    final (:text, :isLowest) = cell;
    return Padding(
      padding: const EdgeInsets.only(top: s14, bottom: s14, left: s16),
      child: Wrap(
        spacing: s8,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          Text(text, style: (isLowest ? context.strongText : context.bodyText).tabular),
          if (isLowest)
            Text(
              context.localization.compare_best,
              style: context.smallText.copyWith(color: kBronzeInk),
            ),
        ],
      ),
    );
  }
}

class _ComparedHead extends StatelessWidget {
  const _ComparedHead({required this.home, required this.onRemove});

  final ComparedProperty home;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    final words = context.localization;
    final property = home.property;
    final photo = property.photos.firstOrNull;
    final name = context.nameOf(property.building);

    return Padding(
      padding: const EdgeInsets.only(left: s16, bottom: s20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          RepaintBoundary(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(kRadiusPhoto),
              child: AspectRatio(
                aspectRatio: 4 / 3,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    PropertyPhotoView(photo, alt: photo?.altIn(context.languageCode) ?? ''),
                    Positioned(
                      top: s8,
                      right: s8,
                      child: Pressable(
                        onTap: onRemove,
                        label: words.compare_remove(name),
                        focusRadius: kTouchTarget,
                        builder: (context, isHovered) => Container(
                          width: kTouchTarget,
                          height: kTouchTarget,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: isHovered ? kLinen : kPaper,
                            shape: BoxShape.circle,
                          ),
                          child: const GlyphIcon(AppGlyph.cross, height: s12),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: s4),
          TextLink(
            name,
            style: context.titleText,
            onTap: () => context.go(RoutePath.property(property.slug)),
          ),
          if (property.goneReason(DateTime.now()) == null)
            ConfirmedBadge(words.confirmed(property)),
        ],
      ),
    );
  }
}
