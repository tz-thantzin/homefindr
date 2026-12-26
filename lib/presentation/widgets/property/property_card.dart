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
import '../../../domain/models/city.dart';
import '../../../domain/models/property.dart';
import '../../extensions/property_text.dart';
import '../common/app_glyph.dart';
import '../common/page_parts.dart';
import '../common/pressable.dart';
import 'compare_toggle.dart';
import 'photo_strip.dart';
import 'property_badges.dart';

enum PropertyCardLayout {
  /// Photo on top, for a grid.
  tall,

  /// Photo on the left, for a list.
  wide,
}

class PropertyCard extends ConsumerWidget {
  const PropertyCard({super.key, required this.property, this.layout = PropertyCardLayout.tall});

  static const double _photoRatio = 4 / 3;
  static const double _wideMinHeight = 240;

  final Property property;
  final PropertyCardLayout layout;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final city = ref.watch(cityProvider(property.building.cityId)).value;
    if (city == null) return const Skeleton(height: 420);

    void open() => context.go(RoutePath.property(property.slug));
    final photo = _CardPhoto(property: property, onTap: open);
    final facts = _CardFacts(property: property, city: city, onTap: open);

    return switch (layout) {
      PropertyCardLayout.tall => Panel(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            AspectRatio(aspectRatio: _photoRatio, child: photo),
            Expanded(child: facts),
          ],
        ),
      ),
      PropertyCardLayout.wide => Panel(
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: _wideMinHeight),
          child: IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(flex: 5, child: photo),
                Expanded(flex: 6, child: facts),
              ],
            ),
          ),
        ),
      ),
    };
  }
}

class _CardPhoto extends StatelessWidget {
  const _CardPhoto({required this.property, required this.onTap});

  final Property property;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final words = context.localization;
    final gone = property.goneReason(DateTime.now());
    return Stack(
      children: [
        Positioned.fill(
          child: PhotoStrip(photos: property.photos, onTap: onTap),
        ),
        Positioned(
          top: s12,
          left: s12,
          right: kTouchTarget + s16,
          child: Align(
            alignment: Alignment.topLeft,
            child: IgnorePointer(
              child: gone == null
                  ? ConfirmedBadge(words.confirmed(property))
                  : PaperBadge(words.listing_gone_short(gone.name)),
            ),
          ),
        ),
        Positioned(
          top: s8,
          right: s8,
          child: SaveButton(propertyId: property.id),
        ),
      ],
    );
  }
}

class _CardFacts extends StatelessWidget {
  const _CardFacts({required this.property, required this.city, required this.onTap});

  final Property property;
  final City city;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final words = context.localization;
    final name = context.nameOf(property.building);
    final terms = words.termsOf(property, city);
    final lineId = property.goneReason(DateTime.now()) == null ? property.lineId : null;

    final description = Pressable(
      onTap: onTap,
      isLink: true,
      builder: (context, isHovered) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          PriceText(
            formatMoney(property.price, city.currency),
            period: property.isRent ? words.a_month : null,
          ),
          Text(words.pricePerSqm(property, city), style: context.smallText.muted),
          if (terms != null)
            Padding(
              padding: const EdgeInsets.only(top: s4),
              child: Text(terms, style: context.smallText),
            ),
          const SizedBox(height: s10),
          Text(
            name,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: context.strongText.copyWith(
              fontSize: tx18,
              decoration: isHovered ? TextDecoration.underline : null,
              decorationColor: kBronze,
              decorationThickness: 2,
            ),
          ),
          Text(words.placeOf(property.building, city), style: context.bodyText.muted),
          const SizedBox(height: s12),
          _FactIcons(property: property),
        ],
      ),
    );

    return Padding(
      padding: const EdgeInsets.fromLTRB(s16, s16, s16, s8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(child: description),
          const SizedBox(height: s12),
          const Divider(),
          const SizedBox(height: s8),
          Row(
            children: [
              Expanded(
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: CompareToggle(property: property),
                ),
              ),
              if (lineId != null)
                LineButton(lineId: lineId, label: 'LINE', about: words.line_about(name)),
            ],
          ),
        ],
      ),
    );
  }
}

class _FactIcons extends StatelessWidget {
  const _FactIcons({required this.property});

  final Property property;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: s16,
      runSpacing: s4,
      children: [
        for (final (:glyph, :text) in context.localization.shortFacts(property))
          Row(
            mainAxisSize: MainAxisSize.min,
            spacing: s6,
            children: [
              GlyphIcon(glyph, height: s18, color: kNavyMuted),
              Text(text, style: context.bodyText),
            ],
          ),
      ],
    );
  }
}
