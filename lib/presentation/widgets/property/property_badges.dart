import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../core/constants/constant_colors.dart';
import '../../../core/constants/constant_motion.dart';
import '../../../core/constants/constant_sizes.dart';
import '../../../core/extensions/context_ex.dart';
import '../../../core/extensions/theme_ex.dart';
import '../../../core/providers/favorite_provider.dart';
import '../../../core/router/app_router.dart';
import '../../../domain/models/session.dart';
import '../../extensions/navigation.dart';
import '../common/app_glyph.dart';
import '../common/pressable.dart';

/// Light through the keyhole. The lamp needs navy behind it and words beside it.
class ConfirmedBadge extends StatelessWidget {
  const ConfirmedBadge(this.label, {super.key});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: s10, vertical: s4),
      decoration: BoxDecoration(color: kNavy, borderRadius: BorderRadius.circular(kRadiusPhoto)),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        spacing: s8,
        children: [
          const GlyphIcon(AppGlyph.keyhole, height: s14, color: kLamp),
          Flexible(
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: context.smallText.onNavy,
            ),
          ),
        ],
      ),
    );
  }
}

/// White words on a photo, for what is not a promise.
class PaperBadge extends StatelessWidget {
  const PaperBadge(this.label, {super.key});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: s10, vertical: s4),
      decoration: BoxDecoration(color: kPaper, borderRadius: BorderRadius.circular(kRadiusPhoto)),
      child: Text(label, style: context.smallStrongText),
    );
  }
}

/// The heart. With [hasLabel] it says in words what it did.
class SaveButton extends ConsumerWidget {
  const SaveButton({super.key, required this.propertyId, this.hasLabel = false});

  final String propertyId;
  final bool hasLabel;

  Future<void> _toggle(BuildContext context, WidgetRef ref) async {
    try {
      await ref.read(favoritesProvider.notifier).toggle(propertyId);
    } on SignedOut {
      if (!context.mounted) return;
      context.go(RoutePath.accountThen('${context.location}'));
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final words = context.localization;
    final isSaved = ref.watch(favoritesProvider.select((ids) => ids.contains(propertyId)));
    final heart = AnimatedSwitcher(
      duration: kMotionQuick,
      child: GlyphIcon(
        isSaved ? AppGlyph.heartFilled : AppGlyph.heart,
        key: ValueKey(isSaved),
        height: s20,
        fill: kBronze,
      ),
    );

    return Pressable(
      onTap: () => _toggle(context, ref),
      label: words.save,
      isSelected: isSaved,
      focusRadius: hasLabel ? kRadiusControl : kTouchTarget,
      builder: (context, isHovered) {
        if (!hasLabel) {
          return AnimatedContainer(
            duration: kMotionQuick,
            width: kTouchTarget,
            height: kTouchTarget,
            alignment: Alignment.center,
            decoration: BoxDecoration(color: isHovered ? kLinen : kPaper, shape: BoxShape.circle),
            child: heart,
          );
        }
        return SizedBox(
          height: kTouchTarget,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            spacing: s8,
            children: [
              heart,
              Text(isSaved ? words.saved : words.save, style: context.smallText),
            ],
          ),
        );
      },
    );
  }
}

/// Opens the app on a phone. On a computer LINE shows a code for the phone to scan.
class LineButton extends StatelessWidget {
  const LineButton({
    super.key,
    required this.lineId,
    required this.label,
    required this.about,
    this.isWide = false,
  });

  final String lineId;
  final String label;

  /// What a screen reader says, with the name of the home in it.
  final String about;
  final bool isWide;

  Future<void> _open() {
    final account = lineId.startsWith('@') ? lineId : '~$lineId';
    return launchUrl(
      Uri.parse('https://line.me/R/ti/p/${Uri.encodeComponent(account)}'),
      mode: LaunchMode.externalApplication,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Pressable(
      onTap: _open,
      label: about,
      isLink: true,
      builder: (context, isHovered) => AnimatedContainer(
        duration: kMotionQuick,
        height: isWide ? kButtonHeight : kTouchTarget,
        padding: const EdgeInsets.symmetric(horizontal: s12),
        decoration: BoxDecoration(
          color: kPaper,
          borderRadius: BorderRadius.circular(kRadiusControl),
          border: Border.all(color: isHovered ? kNavy : kOutline),
        ),
        child: Row(
          mainAxisSize: isWide ? MainAxisSize.max : MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          spacing: s8,
          children: [
            const LineMark(),
            if (label.isNotEmpty)
              Text(label, style: isWide ? context.strongText : context.smallStrongText),
          ],
        ),
      ),
    );
  }
}
