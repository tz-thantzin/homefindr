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
import '../common/pressable.dart';

/// Every available home in the building, including those whose floor the agent left out.
class UnitList extends StatelessWidget {
  const UnitList({super.key, required this.homes, required this.city});

  final List<Property> homes;
  final City city;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: kRule)),
      ),
      child: Column(
        children: [for (final home in homes) _Unit(home: home, city: city)],
      ),
    );
  }
}

class _Unit extends StatelessWidget {
  const _Unit({required this.home, required this.city});

  final Property home;
  final City city;

  @override
  Widget build(BuildContext context) {
    final words = context.localization;
    final floor = home.floor;
    final floorText = Text(
      floor == null ? words.floor_on_request : '${words.floor} $floor',
      style: context.strongText,
    );
    final facts = Text(
      words.shortFacts(home).take(3).map((fact) => fact.text).join(', '),
      style: context.bodyText.muted,
    );
    final price = Text.rich(
      TextSpan(
        text: formatMoney(home.price, city.currency),
        style: context.titleText.tabular.copyWith(fontWeight: semiBold),
        children: [
          TextSpan(
            text: ' ${home.isRent ? words.a_month : words.to_buy}',
            style: context.bodyText.muted,
          ),
        ],
      ),
      textAlign: TextAlign.end,
    );

    return Pressable(
      onTap: () => context.go(RoutePath.property(home.slug)),
      isLink: true,
      builder: (context, isHovered) => AnimatedContainer(
        duration: kMotionSettle,
        curve: kMotionCurve,
        padding: EdgeInsets.only(top: s16, bottom: s16, left: isHovered ? s12 : 0),
        decoration: const BoxDecoration(
          border: Border(top: BorderSide(color: kRule)),
        ),
        child: context.isMobile
            ? Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: s16,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [floorText, facts],
                    ),
                  ),
                  Flexible(child: price),
                ],
              )
            : Row(
                crossAxisAlignment: CrossAxisAlignment.baseline,
                textBaseline: TextBaseline.alphabetic,
                spacing: s24,
                children: [
                  SizedBox(width: 128, child: floorText),
                  Expanded(child: facts),
                  SizedBox(
                    width: 192,
                    child: Text(words.confirmed(home), style: context.bodyText.muted),
                  ),
                  SizedBox(width: 208, child: price),
                ],
              ),
      ),
    );
  }
}
