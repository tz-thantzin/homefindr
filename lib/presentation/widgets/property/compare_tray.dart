import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/constants/constant_colors.dart';
import '../../../core/constants/constant_motion.dart';
import '../../../core/constants/constant_sizes.dart';
import '../../../core/extensions/context_ex.dart';
import '../../../core/extensions/theme_ex.dart';
import '../../../core/providers/compare_provider.dart';
import '../../../core/router/app_router.dart';
import '../../../domain/models/compared_home.dart';
import '../../extensions/navigation.dart';
import '../common/app_button.dart';
import '../common/pressable.dart';
import '../common/property_photo_view.dart';

/// Follows the visitor from page to page once a home is chosen to compare.
class CompareTray extends ConsumerWidget {
  const CompareTray({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final compared = ref.watch(comparedHomesProvider);
    final isOpen = compared.isNotEmpty && context.location.path != RoutePath.compare;

    return AnimatedSwitcher(
      duration: context.prefersReducedMotion ? Duration.zero : kMotionTravel,
      switchInCurve: kMotionCurve,
      switchOutCurve: kMotionCurve,
      transitionBuilder: (tray, animation) => SlideTransition(
        position: animation.drive(Tween(begin: const Offset(0, 1.2), end: Offset.zero)),
        child: tray,
      ),
      child: isOpen ? _Tray(compared: compared) : const SizedBox.shrink(),
    );
  }
}

class _Tray extends ConsumerWidget {
  const _Tray({required this.compared});

  final List<ComparedHome> compared;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final words = context.localization;
    final isMobile = context.isMobile;
    final button = AppButton(
      label: words.compare_homes(compared.length),
      look: ButtonLook.bronze,
      padding: s16,
      isWide: isMobile,
      onPressed: () => context.go(RoutePath.comparison(compared.map((home) => home.slug))),
    );

    return Semantics(
      container: true,
      label: words.compare_tray,
      // Painted on its own for the same reason as a panel: the photos in it.
      child: RepaintBoundary(
        child: Container(
          margin: isMobile ? null : const EdgeInsets.only(right: s32, bottom: s24),
          padding: const EdgeInsets.all(s12),
          decoration: BoxDecoration(
            color: kNavy,
            borderRadius: isMobile ? null : BorderRadius.circular(kRadiusControl),
          ),
          child: Row(
            mainAxisSize: isMobile ? MainAxisSize.max : MainAxisSize.min,
            spacing: isMobile ? s10 : s16,
            children: [
              Row(
                spacing: isMobile ? s4 : s8,
                children: [
                  for (var place = 0; place < kMostCompared; place++)
                    _Slot(compared.elementAtOrNull(place)),
                ],
              ),
              if (isMobile) Expanded(child: button) else button,
              TextLink(
                words.compare_clear,
                isUnderlined: true,
                style: context.bodyText.onNavy,
                onTap: ref.read(comparedHomesProvider.notifier).clear,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Slot extends StatelessWidget {
  const _Slot(this.home);

  final ComparedHome? home;

  @override
  Widget build(BuildContext context) {
    final home = this.home;
    final size = context.isMobile ? s40 : s52;
    return Container(
      width: size,
      height: size,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: kNavyRaised,
        borderRadius: BorderRadius.circular(kRadiusPhoto),
        border: Border.all(color: kNavyRule),
      ),
      child: home == null ? null : PathPhotoView(home.photo, alt: context.nameOf(home)),
    );
  }
}
