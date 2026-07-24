import 'package:flutter/material.dart';
import 'app_colors.dart';
import 'app_constants.dart';

/// Risk level classification system
/// 5-level risk system as defined in Architecture.md
enum RiskLevel {
  safe,
  low,
  medium,
  high,
  critical;

  /// Human-readable label for this risk level
  String get label {
    switch (this) {
      case RiskLevel.safe:
        return 'Safe';
      case RiskLevel.low:
        return 'Low Risk';
      case RiskLevel.medium:
        return 'Medium Risk';
      case RiskLevel.high:
        return 'High Risk';
      case RiskLevel.critical:
        return 'Critical Risk';
    }
  }

  /// Semantic description for accessibility
  String get semanticLabel {
    switch (this) {
      case RiskLevel.safe:
        return 'This transaction appears safe';
      case RiskLevel.low:
        return 'This transaction has low risk indicators';
      case RiskLevel.medium:
        return 'This transaction has moderate risk indicators, review recommended';
      case RiskLevel.high:
        return 'This transaction has high risk indicators, caution advised';
      case RiskLevel.critical:
        return 'This transaction has critical risk indicators, extreme caution advised';
    }
  }

  /// Color associated with this risk level
  Color get color {
    switch (this) {
      case RiskLevel.safe:
        return AppColors.riskSafe;
      case RiskLevel.low:
        return AppColors.riskLow;
      case RiskLevel.medium:
        return AppColors.riskMedium;
      case RiskLevel.high:
        return AppColors.riskHigh;
      case RiskLevel.critical:
        return AppColors.riskCritical;
    }
  }

  /// Icon associated with this risk level
  IconData get icon {
    switch (this) {
      case RiskLevel.safe:
        return Icons.check_circle;
      case RiskLevel.low:
        return Icons.info;
      case RiskLevel.medium:
        return Icons.warning_amber_rounded;
      case RiskLevel.high:
        return Icons.error;
      case RiskLevel.critical:
        return Icons.cancel;
    }
  }

  /// Map a numeric risk score (0-100) to a RiskLevel
  static RiskLevel fromScore(double score) {
    if (score <= AppConstants.riskSafeMax) return RiskLevel.safe;
    if (score <= AppConstants.riskLowMax) return RiskLevel.low;
    if (score <= AppConstants.riskMediumMax) return RiskLevel.medium;
    if (score <= AppConstants.riskHighMax) return RiskLevel.high;
    return RiskLevel.critical;
  }
}
