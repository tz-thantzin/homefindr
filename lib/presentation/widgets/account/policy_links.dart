import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/constants/constant_colors.dart';
import '../../../core/constants/constant_sizes.dart';
import '../../../core/extensions/context_ex.dart';
import '../../../core/extensions/theme_ex.dart';
import '../../../core/providers/place_providers.dart';
import '../../../core/router/app_router.dart';
import '../../../domain/models/site_page.dart';
import '../common/pressable.dart';

/// Belongs beside each form that asks for personal details.
class PolicyLinks extends ConsumerWidget {
  const PolicyLinks({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final pages = ref.watch(sitePagesProvider).value ?? const <SitePage>[];
    final policies = pages.where((page) => SitePage.policies.contains(page.id));
    if (policies.isEmpty) return const SizedBox.shrink();

    final style = context.smallText.muted;
    return Padding(
      padding: const EdgeInsets.only(top: s16),
      child: Wrap(
        spacing: s16,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          Text(context.localization.site_policies, style: style),
          for (final page in policies)
            TextLink(
              page.titleIn(context.languageCode),
              isUnderlined: true,
              style: style,
              hoverColor: kNavy,
              onTap: () => context.push(RoutePath.page(page.id)),
            ),
        ],
      ),
    );
  }
}
