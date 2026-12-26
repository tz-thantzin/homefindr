import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/extensions/context_ex.dart';
import '../../../core/extensions/theme_ex.dart';
import '../../../core/providers/compare_provider.dart';
import '../../../domain/models/compared_home.dart';
import '../../../domain/models/property.dart';
import '../common/tick_box.dart';

/// Puts a home beside others. With three chosen, any other box says why it cannot be ticked.
class CompareToggle extends ConsumerWidget {
  const CompareToggle({super.key, required this.property});

  final Property property;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final words = context.localization;
    final compared = ref.watch(comparedHomesProvider);
    final isChosen = compared.any((home) => home.slug == property.slug);
    final isBlocked = !isChosen && compared.length >= kMostCompared;

    final box = TickBox(
      label: words.compare,
      isTicked: isChosen,
      style: context.smallText,
      onChanged: isBlocked
          ? null
          : (_) => ref.read(comparedHomesProvider.notifier).toggle(ComparedHome.of(property)),
    );
    return isBlocked ? Tooltip(message: words.compare_full, child: box) : box;
  }
}
