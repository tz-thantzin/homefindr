import 'package:flutter/animation.dart';

// Every animation uses one of these. `open` is for the keyhole alone.
const Duration kMotionQuick = Duration(milliseconds: 140);
const Duration kMotionSettle = Duration(milliseconds: 280);
const Duration kMotionTravel = Duration(milliseconds: 480);
const Duration kMotionOpen = Duration(milliseconds: 1000);

const Curve kMotionCurve = Cubic(0.2, 0, 0, 1);
