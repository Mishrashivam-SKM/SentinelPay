import 'package:flutter/material.dart';
import 'package:sentinelpay_ai/core/constants/app_colors.dart';

class ConfidenceMeter extends StatelessWidget {
  final double confidenceScore;

  const ConfidenceMeter({super.key, required this.confidenceScore});

  @override
  Widget build(BuildContext context) {
    final percentage = (confidenceScore * 100).toInt();
    Color meterColor = AppColors.success;
    if (confidenceScore < 0.5) {
      meterColor = AppColors.error;
    } else if (confidenceScore < 0.8) {
      meterColor = AppColors.warning;
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'AI Confidence',
              style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
            ),
            Text(
              '$percentage%',
              style: TextStyle(color: meterColor, fontWeight: FontWeight.bold),
            ),
          ],
        ),
        const SizedBox(height: 8),
        ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: LinearProgressIndicator(
            value: confidenceScore,
            backgroundColor: Colors.white10,
            valueColor: AlwaysStoppedAnimation<Color>(meterColor),
            minHeight: 8,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          confidenceScore >= 0.8
              ? 'High confidence based on historical data availability.'
              : 'Confidence reduced due to missing historical or community signals.',
          style: const TextStyle(color: Colors.white54, fontSize: 12),
        ),
      ],
    );
  }
}
