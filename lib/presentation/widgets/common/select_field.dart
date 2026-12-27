import 'package:flutter/material.dart';

import '../../../core/constants/constant_colors.dart';
import '../../../core/constants/constant_motion.dart';
import '../../../core/constants/constant_sizes.dart';
import '../../../core/extensions/theme_ex.dart';
import 'app_glyph.dart';
import 'app_popover.dart';
import 'choice.dart';
import 'pressable.dart';

/// Button styled as a form field. Shows the current value.
class FieldButton extends StatelessWidget {
  const FieldButton({
    super.key,
    required this.text,
    required this.onTap,
    this.caption,
    this.isHint = false,
    this.isUsed = false,
    this.isOnNavy = false,
  });

  final String text;
  final VoidCallback onTap;

  /// Label drawn inside the field.
  final String? caption;
  final bool isHint;
  final bool isUsed;
  final bool isOnNavy;

  @override
  Widget build(BuildContext context) {
    final ink = isOnNavy ? kAlabaster : kNavy;
    final caption = this.caption;
    return Pressable(
      onTap: onTap,
      builder: (context, isHovered) => AnimatedContainer(
        duration: kMotionQuick,
        constraints: const BoxConstraints(minHeight: kFieldHeight),
        padding: const EdgeInsets.symmetric(horizontal: s16, vertical: s4),
        decoration: BoxDecoration(
          color: isOnNavy ? kNavyRaised : kPaper,
          borderRadius: BorderRadius.circular(kRadiusControl),
          border: Border.all(color: isHovered || isUsed ? ink : kOutline),
        ),
        child: Row(
          spacing: s12,
          children: [
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (caption != null)
                    Text(
                      caption,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: context.smallText.muted.copyWith(fontSize: tx13, height: 1.35),
                    ),
                  Text(
                    text,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: (caption == null ? context.bodyText : context.strongText).copyWith(
                      color: isHint ? kOutline : ink,
                      height: caption == null ? null : 1.35,
                    ),
                  ),
                ],
              ),
            ),
            GlyphIcon(AppGlyph.chevron, height: s8, color: ink),
          ],
        ),
      ),
    );
  }
}

/// Labeled dropdown for picking one option.
class SelectField<T> extends StatelessWidget {
  const SelectField({
    super.key,
    required this.label,
    required this.options,
    required this.value,
    required this.onChanged,
    this.groupOf,
    this.isOnNavy = false,
  });

  final String label;
  final List<Option<T>> options;
  final T value;
  final ValueChanged<T> onChanged;

  /// Group header for an option, if the list is grouped.
  final String Function(T value)? groupOf;
  final bool isOnNavy;

  @override
  Widget build(BuildContext context) {
    final chosen = options.where((option) => option.value == value).firstOrNull;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      spacing: s6,
      children: [
        Text(
          label,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: context.smallStrongText.copyWith(color: isOnNavy ? kAlabaster : null),
        ),
        AppPopover(
          padding: const EdgeInsets.symmetric(vertical: s8),
          anchorBuilder: (context, toggle) =>
              FieldButton(text: chosen?.label ?? '', onTap: toggle, isOnNavy: isOnNavy),
          panelBuilder: (context, close) => OptionList(
            options: options,
            value: value,
            groupOf: groupOf,
            onChosen: (value) {
              close();
              onChanged(value);
            },
          ),
        ),
      ],
    );
  }
}

/// Dropdown with its label inside the field, for bars where space is tight.
class MenuField<T> extends StatelessWidget {
  const MenuField({
    super.key,
    required this.caption,
    required this.options,
    required this.value,
    required this.onChanged,
    this.text,
  });

  final String caption;
  final List<Option<T>> options;
  final T value;
  final ValueChanged<T> onChanged;

  /// Replaces the label of the selected option, e.g. with a shorter one.
  final String? text;

  @override
  Widget build(BuildContext context) {
    return AppPopover(
      width: 240,
      padding: const EdgeInsets.symmetric(vertical: s8),
      anchorBuilder: (context, toggle) => FieldButton(
        caption: caption,
        text: text ?? options.firstWhere((option) => option.value == value).label,
        isUsed: value != null,
        onTap: toggle,
      ),
      panelBuilder: (context, close) => OptionList<T>(
        options: options,
        value: value,
        onChosen: (value) {
          close();
          onChanged(value);
        },
      ),
    );
  }
}

/// Dropdown content. Built lazily because some lists are long.
class OptionList<T> extends StatelessWidget {
  const OptionList({
    super.key,
    required this.options,
    required this.value,
    required this.onChosen,
    this.groupOf,
  });

  final List<Option<T>> options;
  final T value;
  final ValueChanged<T> onChosen;
  final String Function(T value)? groupOf;

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      shrinkWrap: true,
      padding: EdgeInsets.zero,
      itemCount: options.length,
      itemBuilder: (context, index) {
        final (:value, :label) = options[index];
        final tile = OptionTile(
          label: label,
          isChosen: value == this.value,
          onTap: () => onChosen(value),
        );
        final group = groupOf?.call(value);
        if (group == null || index > 0 && groupOf!(options[index - 1].value) == group) return tile;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(s16, s12, s16, s4),
              child: Text(group, style: context.smallText.muted),
            ),
            tile,
          ],
        );
      },
    );
  }
}

class OptionTile extends StatelessWidget {
  const OptionTile({super.key, required this.label, required this.onTap, this.isChosen = false});

  final String label;
  final VoidCallback onTap;
  final bool isChosen;

  @override
  Widget build(BuildContext context) {
    return Pressable(
      onTap: onTap,
      isSelected: isChosen,
      focusRadius: 0,
      builder: (context, isHovered) => Container(
        width: double.infinity,
        constraints: const BoxConstraints(minHeight: kTouchTarget),
        padding: const EdgeInsets.symmetric(horizontal: s16, vertical: s8),
        color: isHovered ? kAlabaster : null,
        child: Text(label, style: isChosen ? context.strongText : context.bodyText),
      ),
    );
  }
}
