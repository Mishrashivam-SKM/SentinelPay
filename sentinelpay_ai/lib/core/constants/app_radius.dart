import 'package:flutter/material.dart';

/// Design System - Border Radius
class AppRadius {
  AppRadius._(); // Private constructor to prevent instantiation

  static const double sm = 8.0;
  static const double md = 12.0;
  static const double lg = 16.0;
  static const double xl = 24.0;
  static const double full = 9999.0;

  static BorderRadius circular(double radius) => BorderRadius.circular(radius);

  static const BorderRadius card = BorderRadius.all(Radius.circular(md));
  static const BorderRadius button = BorderRadius.all(Radius.circular(lg));
  static const BorderRadius dialog = BorderRadius.all(Radius.circular(xl));
}
