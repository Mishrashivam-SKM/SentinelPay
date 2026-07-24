import 'package:flutter/material.dart';
import '../../core/constants/app_spacing.dart';
import '../../core/constants/app_radius.dart';
import '../../core/constants/app_typography.dart';
import '../../core/constants/risk_levels.dart';

/// Multi-modal risk indicator widget
/// Per ProductReview.md: color + icon + text for risk communication.
/// Accessible with semantic labels.
class RiskIndicator extends StatelessWidget {
  final RiskLevel level;
  final double iconSize;
  final bool compact;

  const RiskIndicator({
    super.key,
    required this.level,
    this.iconSize = 20,
    this.compact = false,
  });

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: level.semanticLabel,
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: compact ? AppSpacing.sm : AppSpacing.md,
          vertical: compact ? AppSpacing.xs : AppSpacing.sm,
        ),
        decoration: BoxDecoration(
          color: level.color.withValues(alpha: 0.1),
          borderRadius: AppRadius.card,
          border: Border.all(color: level.color, width: 1),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(level.icon, color: level.color, size: iconSize),
            SizedBox(width: compact ? AppSpacing.xs : AppSpacing.sm),
            Text(
              level.label.toUpperCase(),
              style: AppTypography.caption.copyWith(
                color: level.color,
                fontWeight: FontWeight.w600,
                fontSize: compact ? 11 : 13,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
