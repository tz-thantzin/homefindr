import 'package:flutter/animation.dart';

// Shared animation durations. `kMotionOpen` is only for the keyhole transition.
const Duration kMotionQuick = Duration(milliseconds: 140);
const Duration kMotionSettle = Duration(milliseconds: 280);
const Duration kMotionTravel = Duration(milliseconds: 480);
const Duration kMotionOpen = Duration(milliseconds: 1000);

const Curve kMotionCurve = Cubic(0.2, 0, 0, 1);
