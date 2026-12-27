import 'package:flutter/material.dart';

import '../../../core/constants/constant_colors.dart';
import '../../../core/constants/constant_sizes.dart';

/// Base for everything tappable. Handles hover, focus, keyboard activation and semantics.
class Pressable extends StatefulWidget {
  const Pressable({
    super.key,
    required this.onTap,
    required this.builder,
    this.label,
    this.isLink = false,
    this.isSelected,
    this.isChecked,
    this.focusRadius = kRadiusControl,
  });

  final VoidCallback? onTap;
  final Widget Function(BuildContext context, bool isHovered) builder;

  /// Semantic label, for content that has no text of its own.
  final String? label;
  final bool isLink;
  final bool? isSelected;

  /// Set for checkboxes, null for everything else.
  final bool? isChecked;
  final double focusRadius;

  @override
  State<Pressable> createState() => _PressableState();
}

class _PressableState extends State<Pressable> {
  bool _isHovered = false;
  bool _isFocused = false;

  @override
  Widget build(BuildContext context) {
    final isEnabled = widget.onTap != null;
    return Semantics(
      button: !widget.isLink && widget.isChecked == null,
      link: widget.isLink,
      enabled: isEnabled,
      selected: widget.isSelected,
      checked: widget.isChecked,
      label: widget.label,
      child: FocusableActionDetector(
        enabled: isEnabled,
        mouseCursor: isEnabled ? SystemMouseCursors.click : MouseCursor.defer,
        onShowHoverHighlight: (isHovered) => setState(() => _isHovered = isHovered),
        onShowFocusHighlight: (isFocused) => setState(() => _isFocused = isFocused),
        actions: {
          ActivateIntent: CallbackAction<ActivateIntent>(onInvoke: (_) => widget.onTap?.call()),
        },
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: widget.onTap,
          child: DecoratedBox(
            position: DecorationPosition.foreground,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(widget.focusRadius),
              border: Border.all(
                color: _isFocused ? kBronze : kTransparent,
                width: s2,
                strokeAlign: BorderSide.strokeAlignOutside,
              ),
            ),
            child: widget.builder(context, _isHovered),
          ),
        ),
      ),
    );
  }
}

/// Text link, underlined on hover.
class TextLink extends StatelessWidget {
  const TextLink(
    this.text, {
    super.key,
    required this.onTap,
    required this.style,
    this.hoverColor,
    this.isUnderlined = false,
  });

  final String text;
  final VoidCallback onTap;
  final TextStyle style;
  final Color? hoverColor;
  final bool isUnderlined;

  @override
  Widget build(BuildContext context) {
    return Pressable(
      onTap: onTap,
      isLink: true,
      builder: (context, isHovered) => ConstrainedBox(
        constraints: const BoxConstraints(minHeight: kTouchTarget),
        child: Align(
          alignment: Alignment.centerLeft,
          widthFactor: 1,
          heightFactor: 1,
          child: Text(
            text,
            style: style.copyWith(
              color: isHovered ? hoverColor : null,
              decoration: isHovered || isUnderlined ? TextDecoration.underline : null,
              decorationColor: isHovered ? kBronze : kOutline,
            ),
          ),
        ),
      ),
    );
  }
}
