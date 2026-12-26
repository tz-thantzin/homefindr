import 'package:flutter/material.dart';

import '../../../core/constants/constant_sizes.dart';
import '../../../core/extensions/context_ex.dart';
import '../../../core/extensions/theme_ex.dart';
import 'app_button.dart';
import 'page_parts.dart';

/// The heading of a part of a page, for screen readers as well.
class SectionTitle extends StatelessWidget {
  const SectionTitle(this.text, {super.key, this.color});

  final String text;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      header: true,
      child: Text(text, style: context.sectionText.copyWith(color: color)),
    );
  }
}

/// Cards in a grid, or in a row to swipe where the screen is narrow, under their heading.
class CardSection extends StatelessWidget {
  const CardSection({
    super.key,
    required this.title,
    required this.columns,
    required this.children,
    this.moreLabel,
    this.onMore,
  });

  static const double _swipeWidth = 300;

  final String title;
  final int columns;
  final List<Widget> children;
  final String? moreLabel;
  final VoidCallback? onMore;

  @override
  Widget build(BuildContext context) {
    final moreLabel = this.moreLabel;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Gutter(child: SectionTitle(title)),
        const SizedBox(height: s20),
        if (context.isMobile)
          SwipeRow(itemWidth: _swipeWidth, children: children)
        else
          Gutter(
            child: EvenGrid(columns: columns, children: children),
          ),
        if (moreLabel != null) ...[
          const SizedBox(height: s24),
          Gutter(
            child: AppButton(
              label: moreLabel,
              onPressed: onMore,
              look: ButtonLook.outline,
              isWide: context.isMobile,
            ),
          ),
        ],
      ],
    );
  }
}
