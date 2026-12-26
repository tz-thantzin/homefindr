import 'package:flutter/material.dart';

import '../../../core/constants/constant_colors.dart';
import '../../../core/constants/constant_sizes.dart';
import '../../../core/extensions/context_ex.dart';
import '../../../core/extensions/theme_ex.dart';
import 'app_button.dart';

/// The one centred column of every page.
class Gutter extends StatelessWidget {
  const Gutter({super.key, required this.child, this.vertical = 0});

  final Widget child;
  final double vertical;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: context.gutter, vertical: vertical),
      child: child,
    );
  }
}

/// White, with a hairline around it. Homes, buildings and forms lie on one.
class Panel extends StatelessWidget {
  const Panel({
    super.key,
    required this.child,
    this.padding = EdgeInsets.zero,
    this.radius = kRadiusControl,
    this.isHovered = false,
  });

  final Widget child;
  final EdgeInsets padding;
  final double radius;
  final bool isHovered;

  @override
  Widget build(BuildContext context) {
    // A photo is an <img> element, and what lies on it needs another canvas on top. Painted on its
    // own, every panel shares one such canvas. Together, each photo would need its own, and the
    // engine stops after eight.
    return RepaintBoundary(
      child: Container(
        clipBehavior: Clip.antiAlias,
        padding: padding,
        decoration: BoxDecoration(color: kPaper, borderRadius: BorderRadius.circular(radius)),
        foregroundDecoration: BoxDecoration(
          borderRadius: BorderRadius.circular(radius),
          border: Border.all(color: isHovered ? kOutline : kRule),
        ),
        child: child,
      ),
    );
  }
}

/// Children in columns, each row as high as its highest child.
class EvenGrid extends StatelessWidget {
  const EvenGrid({super.key, required this.columns, required this.children, this.gap = s16});

  final int columns;
  final double gap;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: gap,
      children: [
        for (var start = 0; start < children.length; start += columns)
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: gap,
              children: [
                for (var index = start; index < start + columns; index++)
                  Expanded(
                    child: index < children.length ? children[index] : const SizedBox.shrink(),
                  ),
              ],
            ),
          ),
      ],
    );
  }
}

/// A row to swipe, for a phone where a grid would push everything else away.
class SwipeRow extends StatelessWidget {
  const SwipeRow({super.key, required this.children, required this.itemWidth, this.controller});

  final List<Widget> children;
  final double itemWidth;
  final ScrollController? controller;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      controller: controller,
      scrollDirection: Axis.horizontal,
      padding: EdgeInsets.symmetric(horizontal: context.gutter),
      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: s16,
          children: [for (final child in children) SizedBox(width: itemWidth, child: child)],
        ),
      ),
    );
  }
}

/// A label with its value at the other end of the line.
class FactRow extends StatelessWidget {
  const FactRow({
    super.key,
    required this.label,
    required this.value,
    this.isStrong = false,
    this.rule,
  });

  final String label;
  final String value;
  final bool isStrong;

  /// The line above. There is none when null.
  final Color? rule;

  @override
  Widget build(BuildContext context) {
    final rule = this.rule;
    return Container(
      padding: const EdgeInsets.symmetric(vertical: s10),
      decoration: rule == null
          ? null
          : BoxDecoration(
              border: Border(top: BorderSide(color: rule)),
            ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: s16,
        children: [
          Expanded(
            flex: 3,
            child: Text(label, style: isStrong ? context.strongText : context.bodyText.muted),
          ),
          Expanded(
            flex: 2,
            child: Text(
              value,
              textAlign: TextAlign.end,
              style: (isStrong ? context.strongText : context.bodyText).tabular,
            ),
          ),
        ],
      ),
    );
  }
}

/// A price with what it is for beside it.
class PriceText extends StatelessWidget {
  const PriceText(this.price, {super.key, this.period, this.style});

  final String price;
  final String? period;
  final TextStyle? style;

  @override
  Widget build(BuildContext context) {
    final style = (this.style ?? context.priceText).tabular;
    return Text.rich(
      TextSpan(
        text: price,
        style: style,
        children: [
          if (period != null)
            TextSpan(
              text: ' $period',
              style: context.bodyText.copyWith(color: style.color?.withValues(alpha: 0.75)),
            ),
        ],
      ),
    );
  }
}

/// Holds the place of something that is still on its way.
class Skeleton extends StatelessWidget {
  const Skeleton({super.key, this.height, this.radius = kRadiusControl});

  final double? height;
  final double radius;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      decoration: BoxDecoration(color: kLinen, borderRadius: BorderRadius.circular(radius)),
    );
  }
}

/// Says what went wrong or what is missing, and what to do next.
class Notice extends StatelessWidget {
  const Notice({super.key, required this.title, this.advice, this.actions = const []});

  /// Something did not load.
  factory Notice.failure(BuildContext context, {required VoidCallback onRetry}) {
    final words = context.localization;
    return Notice(
      title: words.failure_title,
      advice: words.failure_advice,
      actions: [AppButton(label: words.failure_retry, onPressed: onRetry)],
    );
  }

  final String title;
  final String? advice;
  final List<Widget> actions;

  @override
  Widget build(BuildContext context) {
    final advice = this.advice;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: s40),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: context.sectionText),
          if (advice != null) ...[
            const SizedBox(height: s8),
            ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 560),
              child: Text(advice, style: context.bodyText),
            ),
          ],
          if (actions.isNotEmpty) ...[
            const SizedBox(height: s24),
            Wrap(spacing: s12, runSpacing: s12, children: actions),
          ],
        ],
      ),
    );
  }
}
