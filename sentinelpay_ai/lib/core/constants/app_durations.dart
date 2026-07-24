import 'package:flutter/animation.dart';

/// Design System - Animation Durations
class AppDurations {
  AppDurations._(); // Private constructor to prevent instantiation

  static const Duration instant = Duration(milliseconds: 100);
  static const Duration fast = Duration(milliseconds: 200);
  static const Duration normal = Duration(milliseconds: 300);
  static const Duration slow = Duration(milliseconds: 500);
}

/// Design System - Animation Curves
class AppCurves {
  AppCurves._(); // Private constructor to prevent instantiation

  static const Curve standard = Curves.easeInOutCubic;
  static const Curve decelerate = Curves.easeOut;
  static const Curve accelerate = Curves.easeIn;
}
