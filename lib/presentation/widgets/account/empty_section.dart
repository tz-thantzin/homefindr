import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/constants/constant_sizes.dart';
import '../../../core/extensions/context_ex.dart';
import '../../../core/extensions/theme_ex.dart';
import '../../../core/router/app_router.dart';
import '../common/app_button.dart';

/// Says how to fill a part of the account, with a way to start.
class EmptySection extends StatelessWidget {
  const EmptySection(this.advice, {super.key});

  final String advice;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: s8),
        Text(advice, style: context.bodyText.muted),
        const SizedBox(height: s20),
        AppButton(
          label: context.localization.find_homes,
          look: ButtonLook.outline,
          onPressed: () => context.go(RoutePath.rent),
        ),
      ],
    );
  }
}
