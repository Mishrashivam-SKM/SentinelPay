import 'package:flutter/material.dart';
import 'package:sentinelpay_ai/core/constants/app_colors.dart';
import 'package:sentinelpay_ai/features/analysis/domain/entities/risk_analysis_entity.dart';

class RiskFactorChips extends StatelessWidget {
  final List<RiskFactor> factors;

  const RiskFactorChips({super.key, required this.factors});

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8.0,
      runSpacing: 8.0,
      children: factors.map((factor) {
        final isPositive = factor.contribution > 0;
        return Chip(
          backgroundColor: isPositive ? AppColors.error.withValues(alpha: 0.1) : AppColors.success.withValues(alpha: 0.1),
          side: BorderSide(
            color: isPositive ? AppColors.error.withValues(alpha: 0.3) : AppColors.success.withValues(alpha: 0.3),
          ),
          avatar: Icon(
            isPositive ? Icons.warning_rounded : Icons.check_circle_rounded,
            color: isPositive ? AppColors.error : AppColors.success,
            size: 18,
          ),
          label: Text(
            factor.description,
            style: TextStyle(
              color: isPositive ? AppColors.error : AppColors.success,
              fontSize: 12,
              fontWeight: FontWeight.bold,
            ),
          ),
        );
      }).toList(),
    );
  }
}
