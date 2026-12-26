import 'package:flutter/material.dart';

import '../../../core/constants/constant_colors.dart';
import '../../../core/constants/constant_motion.dart';
import '../../../core/constants/constant_sizes.dart';
import '../../../core/extensions/theme_ex.dart';
import 'pressable.dart';

typedef Option<T> = ({T value, String label});

/// A few options side by side, with a navy key that slides under the chosen one.
class ChoiceBar<T> extends StatelessWidget {
  const ChoiceBar({super.key, required this.options, required this.value, required this.onChanged});

  static const double _radius = kRadiusControl - 3;

  final List<Option<T>> options;
  final T value;
  final ValueChanged<T> onChanged;

  @override
  Widget build(BuildContext context) {
    final chosen = options.indexWhere((option) => option.value == value);
    final place = options.length < 2 ? 0.0 : chosen * 2 / (options.length - 1) - 1;

    return Container(
      height: kFieldHeight,
      padding: const EdgeInsets.all(s4),
      decoration: BoxDecoration(
        color: kPaper,
        borderRadius: BorderRadius.circular(kRadiusControl),
        border: Border.all(color: kOutline),
      ),
      child: Stack(
        children: [
          AnimatedAlign(
            duration: kMotionSettle,
            curve: kMotionCurve,
            alignment: Alignment(place, 0),
            child: FractionallySizedBox(
              widthFactor: 1 / options.length,
              heightFactor: 1,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: kNavy,
                  borderRadius: BorderRadius.circular(_radius),
                ),
              ),
            ),
          ),
          Row(
            children: [
              for (final option in options)
                Expanded(
                  child: Pressable(
                    onTap: () => onChanged(option.value),
                    isSelected: option.value == value,
                    focusRadius: _radius,
                    builder: (context, _) => Center(
                      child: Text(
                        option.label,
                        maxLines: 1,
                        style: context.bodyText.copyWith(
                          color: option.value == value ? kAlabaster : kNavy,
                        ),
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

/// The same for longer lists: the options wrap onto as many lines as they need.
class ChoiceWrap<T> extends StatelessWidget {
  const ChoiceWrap({
    super.key,
    required this.legend,
    required this.options,
    required this.value,
    required this.onChanged,
  });

  final String legend;
  final List<Option<T>> options;
  final T value;
  final ValueChanged<T> onChanged;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: s8,
      children: [
        Text(legend, style: context.smallStrongText),
        Wrap(
          spacing: s8,
          runSpacing: s8,
          children: [
            for (final option in options)
              Pressable(
                onTap: () => onChanged(option.value),
                isSelected: option.value == value,
                builder: (context, isHovered) {
                  final isChosen = option.value == value;
                  return AnimatedContainer(
                    duration: kMotionQuick,
                    constraints: const BoxConstraints(minHeight: kTouchTarget),
                    padding: const EdgeInsets.symmetric(horizontal: s14, vertical: s8),
                    decoration: BoxDecoration(
                      color: isChosen ? kNavy : kPaper,
                      borderRadius: BorderRadius.circular(kRadiusControl),
                      border: Border.all(color: isChosen || isHovered ? kNavy : kOutline),
                    ),
                    child: Text(
                      option.label,
                      style: context.bodyText.copyWith(color: isChosen ? kAlabaster : kNavy),
                    ),
                  );
                },
              ),
          ],
        ),
      ],
    );
  }
}
