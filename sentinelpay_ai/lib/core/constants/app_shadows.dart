import 'package:flutter/material.dart';
import 'app_colors.dart';

/// Design System - Shadows & Elevation
class AppShadows {
  AppShadows._(); // Private constructor to prevent instantiation

  static const sm = [
    BoxShadow(
      color: AppColors.shadow,
      blurRadius: 8,
      offset: Offset(0, 2),
    ),
  ];

  static const md = [
    BoxShadow(
      color: AppColors.shadow,
      blurRadius: 16,
      offset: Offset(0, 4),
    ),
  ];

  static const lg = [
    BoxShadow(
      color: AppColors.shadow,
      blurRadius: 24,
      offset: Offset(0, 8),
    ),
  ];
}
