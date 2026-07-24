import 'package:flutter/material.dart';

/// Design System - Spacing
/// 8-point grid system
class AppSpacing {
  AppSpacing._(); // Private constructor to prevent instantiation

  static const double xs = 4.0;
  static const double sm = 8.0;
  static const double md = 16.0;
  static const double lg = 24.0;
  static const double xl = 32.0;
  static const double xxl = 48.0;

  // Screen padding
  static const EdgeInsets screen = EdgeInsets.all(md);

  // Card padding
  static const EdgeInsets card = EdgeInsets.all(md);

  // List item padding
  static const EdgeInsets listItem = EdgeInsets.symmetric(
    horizontal: md,
    vertical: sm,
  );
}
