import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:sentinelpay_ai/core/constants/app_colors.dart';
import 'package:sentinelpay_ai/core/constants/risk_levels.dart';
import 'package:sentinelpay_ai/features/analysis/domain/engine/models/analysis_session.dart';
import 'package:sentinelpay_ai/features/analysis/presentation/widgets/animated_risk_gauge.dart';
import 'package:sentinelpay_ai/features/analysis/presentation/widgets/analysis_timeline_view.dart';
import 'package:sentinelpay_ai/features/analysis/presentation/widgets/confidence_meter.dart';
import 'package:sentinelpay_ai/features/analysis/presentation/widgets/explainability_card.dart';
import 'package:sentinelpay_ai/features/analysis/presentation/widgets/risk_factor_chips.dart';

class AnalysisPage extends StatefulWidget {
  final AnalysisSession session;

  const AnalysisPage({super.key, required this.session});

  @override
  State<AnalysisPage> createState() => _AnalysisPageState();
}

class _AnalysisPageState extends State<AnalysisPage> with TickerProviderStateMixin {
  late final AnimationController _entranceController;
  late final Animation<double> _fadeAnimation;
  int _revealedTraces = 0;
  bool _analysisComplete = false;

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
    
    _startStaggeredReveal();
  }
  
  void _startStaggeredReveal() async {
    for (int i = 0; i < widget.session.analysisTrace.length; i++) {
      await Future.delayed(const Duration(milliseconds: 600));
      if (!mounted) return;
      setState(() {
        _revealedTraces++;
        HapticFeedback.selectionClick();
      });
    }
    
    await Future.delayed(const Duration(milliseconds: 500));
    if (!mounted) return;
    setState(() {
      _analysisComplete = true;
      HapticFeedback.mediumImpact();
    });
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
              // Core visualization of risk (only fully shown when complete or building up)
              AnimatedRiskGauge(
                riskScore: _analysisComplete ? widget.session.riskScore : 0,
                riskLevel: widget.session.riskLevel == 'CRITICAL' ? RiskLevel.critical : 
                           widget.session.riskLevel == 'HIGH' ? RiskLevel.high :
                           widget.session.riskLevel == 'MEDIUM' ? RiskLevel.medium : RiskLevel.safe,
              ),
              const SizedBox(height: 24),
              
              // Explanation if available
              if (_analysisComplete && widget.session.riskAnalysis.explanation != null) ...[
                ExplainabilityCard(explanation: widget.session.riskAnalysis.explanation!),
                const SizedBox(height: 16),
              ],
              
              // Confidence meter
              if (_analysisComplete) ...[
                ConfidenceMeter(confidenceScore: widget.session.confidenceScore),
                const SizedBox(height: 24),
              ],
              
              // Top contributing factors
              if (_analysisComplete && widget.session.riskAnalysis.factors.isNotEmpty) ...[
                const Text('Key Risk Factors', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
                const SizedBox(height: 12),
                RiskFactorChips(factors: widget.session.riskAnalysis.factors),
                const SizedBox(height: 24),
              ],
              
              // Engine Trace Timeline
              const Text('Intelligence Pipeline', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
              const SizedBox(height: 12),
              AnalysisTimelineView(traces: widget.session.analysisTrace.take(_revealedTraces).toList()),
              
              const SizedBox(height: 32),
              
              // Action Buttons
              if (_analysisComplete) _buildContextualActions(),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildContextualActions() {
    final riskLevelStr = widget.session.riskLevel;
    
    if (riskLevelStr == 'CRITICAL' || riskLevelStr == 'HIGH') {
      return Row(
        children: [
          Expanded(
            child: OutlinedButton(
              style: OutlinedButton.styleFrom(
                foregroundColor: Colors.white,
                side: const BorderSide(color: Colors.white30),
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              onPressed: () => context.go('/dashboard'),
              child: const Text('Cancel'),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.error,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              onPressed: () {
                HapticFeedback.heavyImpact();
                context.go('/dashboard');
              },
              child: const Text('Report & Block'),
            ),
          ),
        ],
      );
    } else if (riskLevelStr == 'MEDIUM') {
      return Row(
        children: [
          Expanded(
            child: OutlinedButton(
              style: OutlinedButton.styleFrom(
                foregroundColor: Colors.white,
                side: const BorderSide(color: Colors.white30),
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              onPressed: () => context.go('/dashboard'),
              child: const Text('Cancel Payment'),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.warning,
                foregroundColor: Colors.black,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              onPressed: () {
                HapticFeedback.lightImpact();
                context.go('/dashboard');
              },
              child: const Text('Verify Identity'),
            ),
          ),
        ],
      );
    } else {
      return SizedBox(
        width: double.infinity,
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.success,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(vertical: 16),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          ),
          onPressed: () {
            HapticFeedback.lightImpact();
            context.go('/dashboard');
          },
          child: const Text('Continue Payment'),
        ),
      );
    }
  }
}
