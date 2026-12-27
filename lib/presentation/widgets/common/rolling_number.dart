import 'package:flutter/material.dart';

import '../../../core/constants/constant_motion.dart';
import '../../../core/extensions/context_ex.dart';

/// Number whose digits roll like an odometer.
class RollingNumber extends StatelessWidget {
  const RollingNumber(this.value, {super.key, required this.style});

  final int value;
  final TextStyle style;

  @override
  Widget build(BuildContext context) {
    final digits = '$value'.split('').map(int.parse).toList();
    return Semantics(
      label: '$value',
      excludeSemantics: true,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          for (final (index, digit) in digits.indexed)
            // Key from the right, so the ones digit stays the same wheel when the number gets
            // longer.
            _Wheel(key: ValueKey(digits.length - index), digit: digit, style: style),
        ],
      ),
    );
  }
}

class _Wheel extends StatelessWidget {
  const _Wheel({super.key, required this.digit, required this.style});

  final int digit;
  final TextStyle style;

  @override
  Widget build(BuildContext context) {
    final height = style.fontSize! * (style.height ?? 1);
    return ClipRect(
      child: SizedBox(
        height: height,
        child: TweenAnimationBuilder(
          duration: context.prefersReducedMotion ? Duration.zero : kMotionTravel,
          curve: kMotionCurve,
          tween: Tween<double>(end: digit.toDouble()),
          builder: (context, turn, numbers) => UnconstrainedBox(
            constrainedAxis: Axis.horizontal,
            alignment: Alignment.topCenter,
            clipBehavior: Clip.hardEdge,
            child: Transform.translate(offset: Offset(0, -turn * height), child: numbers),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              for (var number = 0; number < 10; number++)
                SizedBox(
                  height: height,
                  child: Text('$number', style: style),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
