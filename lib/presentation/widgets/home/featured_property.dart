import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/constants/constant_colors.dart';
import '../../../core/constants/constant_motion.dart';
import '../../../core/constants/constant_sizes.dart';
import '../../../core/extensions/context_ex.dart';
import '../../../core/extensions/theme_ex.dart';
import '../../../core/router/app_router.dart';
import '../../../core/utils/money.dart';
import '../../../domain/models/city.dart';
import '../../../domain/models/property.dart';
import '../../extensions/property_text.dart';
import '../common/app_glyph.dart';
import '../common/page_parts.dart';
import '../common/pressable.dart';
import '../common/property_photo_view.dart';
import '../property/property_badges.dart';

/// One real home at a time. Each press of the key opens the next, on top of the last.
class FeaturedProperty extends StatefulWidget {
  const FeaturedProperty({
    super.key,
    required this.properties,
    required this.city,
    required this.bottomInset,
  });

  final List<Property> properties;
  final City city;

  /// What the search card covers at the bottom.
  final double bottomInset;

  @override
  State<FeaturedProperty> createState() => _FeaturedPropertyState();
}

class _FeaturedPropertyState extends State<FeaturedProperty> with SingleTickerProviderStateMixin {
  late final AnimationController _opening = AnimationController(
    vsync: this,
    duration: kMotionOpen,
    value: 1,
  );
  final GlobalKey _keyButton = GlobalKey();

  int _turns = 0;
  Offset _keyhole = Offset.zero;

  @override
  void dispose() {
    _opening.dispose();
    super.dispose();
  }

  Property _at(int turn) => widget.properties[turn % widget.properties.length];

  void _openNext() {
    final frame = context.findRenderObject()! as RenderBox;
    final button = _keyButton.currentContext!.findRenderObject()! as RenderBox;
    setState(() {
      _keyhole = button.localToGlobal(button.size.center(Offset.zero), ancestor: frame);
      _turns++;
    });
    if (context.prefersReducedMotion) {
      _opening.value = 1;
    } else {
      _opening.forward(from: 0);
    }
  }

  Widget _photoOf(Property property) => PropertyPhotoView(
    property.photos.firstOrNull,
    key: ValueKey(property.id),
    alt: property.photos.firstOrNull?.altIn(context.languageCode) ?? '',
  );

  @override
  Widget build(BuildContext context) {
    final property = _at(_turns);
    final hasMore = widget.properties.length > 1;

    return ColoredBox(
      color: kNavy,
      child: Stack(
        fit: StackFit.expand,
        children: [
          // The last photo stays underneath until the new one covers it.
          if (_turns > 0) _photoOf(_at(_turns - 1)),
          ClipPath(
            clipper: _KeyholeClipper(opening: _opening, from: _keyhole),
            child: _photoOf(property),
          ),
          Positioned(
            left: context.gutter,
            right: context.gutter,
            bottom: widget.bottomInset + s24,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              spacing: s12,
              children: [
                Flexible(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(minWidth: 448, maxWidth: 448),
                    child: _Caption(property: property, city: widget.city),
                  ),
                ),
                if (hasMore) _KeyButton(key: _keyButton, turns: _turns, onTap: _openNext),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Caption extends StatelessWidget {
  const _Caption({required this.property, required this.city});

  final Property property;
  final City city;

  @override
  Widget build(BuildContext context) {
    final words = context.localization;
    return Pressable(
      onTap: () => context.go(RoutePath.property(property.slug)),
      isLink: true,
      builder: (context, isHovered) => Container(
        padding: const EdgeInsets.symmetric(horizontal: s18, vertical: s12),
        decoration: BoxDecoration(
          color: kNavy,
          borderRadius: BorderRadius.circular(kRadiusControl),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              children: [
                Expanded(
                  child: PriceText(
                    formatMoney(property.price, city.currency),
                    period: property.isRent ? words.a_month : null,
                    style: context.priceText.onNavy,
                  ),
                ),
                if (!context.isMobile) ConfirmedBadge(words.confirmed(property)),
              ],
            ),
            Text(
              context.nameOf(property.building),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: context.bodyText.onNavy.copyWith(
                decoration: isHovered ? TextDecoration.underline : null,
                decorationColor: kBronze,
                decorationThickness: 2,
              ),
            ),
            Wrap(
              spacing: s16,
              children: [
                for (final (glyph: _, :text) in words.shortFacts(property))
                  Text(text, style: context.smallText.mutedOnNavy),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _KeyButton extends StatelessWidget {
  const _KeyButton({super.key, required this.turns, required this.onTap});

  static const double _height = 104;

  final int turns;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Pressable(
      onTap: onTap,
      builder: (context, isHovered) => AnimatedContainer(
        duration: kMotionQuick,
        height: _height,
        padding: const EdgeInsets.symmetric(horizontal: s18),
        decoration: BoxDecoration(
          color: isHovered ? kBronzeLight : kBronze,
          borderRadius: BorderRadius.circular(kRadiusControl),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          spacing: s6,
          children: [
            AnimatedRotation(
              duration: kMotionTravel,
              curve: kMotionCurve,
              turns: turns.toDouble(),
              child: const GlyphIcon(AppGlyph.keyhole, height: s36),
            ),
            Text(context.localization.next_home, style: context.smallStrongText),
          ],
        ),
      ),
    );
  }
}

/// A keyhole that grows until it is larger than the frame.
class _KeyholeClipper extends CustomClipper<Path> {
  _KeyholeClipper({required this.opening, required this.from}) : super(reclip: opening);

  /// The keyhole of the logo: a circle on top of a skirt.
  static final Path _keyhole = Path()
    ..addOval(Rect.fromCircle(center: Offset.zero, radius: 11.5))
    ..addPolygon(const [Offset(-5.5, 9), Offset(5.5, 9), Offset(10, 36), Offset(-10, 36)], true);

  final Animation<double> opening;
  final Offset from;

  @override
  Path getClip(Size size) {
    if (opening.isCompleted) return Path()..addRect(Offset.zero & size);
    final farthest = [
      Offset.zero,
      size.topRight(Offset.zero),
      size.bottomLeft(Offset.zero),
      size.bottomRight(Offset.zero),
    ].map((corner) => (corner - from).distance).reduce(math.max);
    // Slow while it is still a keyhole, fast once it is only an edge.
    final scale = 1 + math.pow(opening.value, 3) * farthest / 11.5;
    final matrix = Matrix4.identity()
      ..translateByDouble(from.dx, from.dy, 0, 1)
      ..scaleByDouble(scale, scale, 1, 1);
    return _keyhole.transform(matrix.storage);
  }

  @override
  bool shouldReclip(_KeyholeClipper old) => old.from != from || old.opening != opening;
}
