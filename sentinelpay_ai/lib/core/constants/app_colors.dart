import 'package:flutter/material.dart';

/// Design System - Color Palette
/// Dark Mode (AMOLED-optimized)
/// Inspired by: Apple Wallet, Linear, Revolut
class AppColors {
  AppColors._(); // Private constructor to prevent instantiation

  // Background
  static const background = Color(0xFF000000); // Pure black (AMOLED)
  static const surface = Color(0xFF121212); // Elevated surfaces
  static const surfaceVariant = Color(0xFF1E1E1E); // Cards, dialogs

  // Primary (Trust Blue)
  static const primary = Color(0xFF007AFF); // iOS blue
  static const primaryVariant = Color(0xFF0051D5);
  static const onPrimary = Color(0xFFFFFFFF);

  // Risk Levels
  static const riskSafe = Color(0xFF00C853); // Green
  static const riskLow = Color(0xFF2196F3); // Blue
  static const riskMedium = Color(0xFFFFA726); // Orange
  static const riskHigh = Color(0xFFFF6B6B); // Red-orange
  static const riskCritical = Color(0xFFFF1744); // Red

  // Text
  static const textPrimary = Color(0xFFFFFFFF);
  static const textSecondary = Color(0xFFB3B3B3);
  static const textTertiary = Color(0xFF666666);

  // Functional
  static const success = Color(0xFF00C853);
  static const warning = Color(0xFFFFA726);
  static const error = Color(0xFFFF1744);
  static const info = Color(0xFF2196F3);

  // Borders & Dividers
  static const border = Color(0xFF2C2C2C);
  static const divider = Color(0xFF1E1E1E);

  // Shadows (for elevated cards)
  static const shadow = Color(0x40000000);
}
