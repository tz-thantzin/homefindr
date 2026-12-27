import 'package:flutter/material.dart';

import '../../../core/constants/constant_colors.dart';
import '../../../core/constants/constant_motion.dart';
import '../../../core/constants/constant_sizes.dart';
import '../../../core/extensions/theme_ex.dart';
import 'app_glyph.dart';
import 'pressable.dart';

/// Checkbox with a tappable label.
class TickBox extends StatelessWidget {
  const TickBox({
    super.key,
    required this.label,
    required this.isTicked,
    required this.onChanged,
    this.style,
  });

  static const double _box = 20;

  final String label;
  final bool isTicked;

  /// Null disables the checkbox.
  final ValueChanged<bool>? onChanged;
  final TextStyle? style;

  @override
  Widget build(BuildContext context) {
    final onChanged = this.onChanged;
    return Opacity(
      opacity: onChanged == null ? 0.5 : 1,
      child: Pressable(
        onTap: onChanged == null ? null : () => onChanged(!isTicked),
        isChecked: isTicked,
        builder: (context, isHovered) => ConstrainedBox(
          constraints: const BoxConstraints(minHeight: kTouchTarget),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            spacing: s10,
            children: [
              AnimatedContainer(
                duration: kMotionQuick,
                width: _box,
                height: _box,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: isTicked ? kNavy : kPaper,
                  borderRadius: BorderRadius.circular(s4),
                  border: Border.all(color: isTicked || isHovered ? kNavy : kOutline),
                ),
                child: isTicked
                    ? const GlyphIcon(AppGlyph.check, height: s10, color: kAlabaster)
                    : null,
              ),
              Flexible(child: Text(label, style: style ?? context.bodyText)),
            ],
          ),
        ),
      ),
    );
  }
}
