import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:sentinelpay_ai/core/constants/app_colors.dart';
import 'package:sentinelpay_ai/core/constants/risk_levels.dart';
import 'package:sentinelpay_ai/features/analysis/domain/entities/risk_analysis_entity.dart';
import 'package:sentinelpay_ai/features/analysis/presentation/widgets/animated_risk_gauge.dart';
import 'package:sentinelpay_ai/features/analysis/presentation/widgets/analysis_timeline_view.dart';
import 'package:sentinelpay_ai/features/analysis/presentation/widgets/confidence_meter.dart';
import 'package:sentinelpay_ai/features/analysis/presentation/widgets/explainability_card.dart';
import 'package:sentinelpay_ai/features/analysis/presentation/widgets/risk_factor_chips.dart';

class AnalysisPage extends StatefulWidget {
  final RiskAnalysisEntity analysis;

  const AnalysisPage({super.key, required this.analysis});

  @override
  State<AnalysisPage> createState() => _AnalysisPageState();
}

class _AnalysisPageState extends State<AnalysisPage> with TickerProviderStateMixin {
  late final AnimationController _entranceController;
  late final Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _entranceController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );
    _fadeAnimation = CurvedAnimation(parent: _entranceController, curve: Curves.easeOut);
    
    // Start entrance animation
    _entranceController.forward();
  }

  @override
  void dispose() {
    _entranceController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.close, color: Colors.white),
          onPressed: () => context.go('/dashboard'),
        ),
        title: const Text('AI Analysis', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        centerTitle: true,
      ),
      body: FadeTransition(
        opacity: _fadeAnimation,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Core visualization of risk
              AnimatedRiskGauge(
                riskScore: widget.analysis.riskScore,
                riskLevel: widget.analysis.riskLevel,
              ),
              const SizedBox(height: 24),
              
              // Explanation if available
              if (widget.analysis.explanation != null) ...[
                ExplainabilityCard(explanation: widget.analysis.explanation!),
                const SizedBox(height: 16),
              ],
              
              // Confidence meter
              ConfidenceMeter(confidenceScore: widget.analysis.confidenceScore),
              const SizedBox(height: 24),
              
              // Top contributing factors
              if (widget.analysis.factors.isNotEmpty) ...[
                const Text('Key Risk Factors', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
                const SizedBox(height: 12),
                RiskFactorChips(factors: widget.analysis.factors),
                const SizedBox(height: 24),
              ],
              
              // Engine Trace Timeline
              const Text('Intelligence Pipeline', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
              const SizedBox(height: 12),
              AnalysisTimelineView(traces: widget.analysis.traces),
              
              const SizedBox(height: 32),
              
              // Action Buttons
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      style: OutlinedButton.styleFrom(
                        foregroundColor: Colors.white,
                        side: const BorderSide(color: Colors.white30),
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                      onPressed: () {
                         // Stop transaction
                         context.go('/dashboard');
                      },
                      child: const Text('Cancel Payment'),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: widget.analysis.riskLevel == RiskLevel.safe || widget.analysis.riskLevel == RiskLevel.low
                            ? AppColors.primary
                            : AppColors.error,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                      onPressed: () {
                         // Proceed with payment (Demo)
                         HapticFeedback.lightImpact();
                         ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Payment proceeding...')));
                      },
                      child: const Text('Proceed Anyway'),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}
