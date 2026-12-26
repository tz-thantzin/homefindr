import 'package:flutter/material.dart';

import '../../../core/constants/constant_colors.dart';
import '../../../core/constants/constant_motion.dart';
import '../../../core/constants/constant_sizes.dart';
import '../../../core/extensions/theme_ex.dart';
import 'pressable.dart';

enum ButtonLook {
  solid(kNavy, kNavyRaised, kAlabaster),

  /// The one main action of a page.
  bronze(kBronze, kBronzeLight, kNavy),
  outline(kPaper, kPaper, kNavy);

  const ButtonLook(this.background, this.hovered, this.foreground);

  final Color background;
  final Color hovered;
  final Color foreground;
}

class AppButton extends StatelessWidget {
  const AppButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.look = ButtonLook.solid,
    this.leading,
    this.isWide = false,
    this.height = kButtonHeight,
    this.padding = s24,
  });

  final String label;
  final VoidCallback? onPressed;
  final ButtonLook look;
  final Widget? leading;

  /// Takes all the room there is.
  final bool isWide;
  final double height;

  /// The space on either side of the words.
  final double padding;

  @override
  Widget build(BuildContext context) {
    return Opacity(
      opacity: onPressed == null ? 0.6 : 1,
      child: Pressable(
        onTap: onPressed,
        builder: (context, isHovered) => AnimatedContainer(
          duration: kMotionQuick,
          width: isWide ? double.infinity : null,
          constraints: BoxConstraints(minHeight: height),
          padding: EdgeInsets.symmetric(horizontal: padding, vertical: s8),
          decoration: BoxDecoration(
            color: isHovered ? look.hovered : look.background,
            borderRadius: BorderRadius.circular(kRadiusControl),
            border: look == ButtonLook.outline
                ? Border.all(color: isHovered ? kNavy : kOutline)
                : null,
          ),
          child: Row(
            mainAxisSize: isWide ? MainAxisSize.max : MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            spacing: s10,
            children: [
              ?leading,
              Flexible(
                child: Text(
                  label,
                  textAlign: TextAlign.center,
                  style: context.strongText.copyWith(color: look.foreground),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
