import 'package:flutter/material.dart';

import '../../../core/constants/constant_colors.dart';
import '../../../core/constants/constant_sizes.dart';
import '../../../core/extensions/theme_ex.dart';
import 'page_parts.dart';
import 'pressable.dart';

/// The way back. The last step is the page itself and leads nowhere.
class Breadcrumbs extends StatelessWidget {
  const Breadcrumbs({super.key, required this.steps, required this.current});

  final List<({String label, VoidCallback onTap})> steps;
  final String current;

  @override
  Widget build(BuildContext context) {
    return Gutter(
      vertical: s6,
      child: Wrap(
        spacing: s10,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          for (final (:label, :onTap) in steps) ...[
            TextLink(label, onTap: onTap, style: context.smallText.muted, hoverColor: kNavy),
            Text('/', style: context.smallText.muted),
          ],
          Text(current, style: context.smallText),
        ],
      ),
    );
  }
}
