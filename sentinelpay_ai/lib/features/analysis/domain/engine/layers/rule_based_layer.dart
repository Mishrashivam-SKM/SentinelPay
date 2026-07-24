import 'package:sentinelpay_ai/features/analysis/domain/entities/risk_analysis_entity.dart';
import 'package:sentinelpay_ai/features/history/domain/entities/transaction_entity.dart';
import '../models/engine_risk_score.dart';
import '../models/feature_vector.dart';
import '../models/layer_result.dart';
import '../models/analysis_trace.dart';
import 'intelligence_layer.dart';

/// Layer 2: Rule-Based Detection
/// Applies hard constraints, blacklists, and absolute thresholds.
class RuleBasedLayer implements IntelligenceLayer {
  @override
  String get layerName => 'RuleBasedLayer';

  @override
  Future<LayerResult> analyze({
    required TransactionEntity transaction,
    required FeatureVector featureVector,
  }) async {
    final stopwatch = Stopwatch()..start();
    int score = 0;
    final List<RiskFactor> factors = [];

    // Absolute limits
    if (transaction.amount > 100000) {
      score += 400;
      factors.add(const RiskFactor(
        description: 'Transaction exceeds absolute safety limit',
        contribution: 400,
      ));
    }

    // Known bad actors (Mocked)
    if (transaction.upiId.contains('scam')) {
      score += 800;
      factors.add(const RiskFactor(
        description: 'Beneficiary matches known fraud signature',
        contribution: 800,
      ));
    }
    
    // New account transfer constraint
    if (featureVector.beneficiaryAgeDays < 7 && transaction.amount > 10000) {
      score += 200;
      factors.add(const RiskFactor(
        description: 'High value transfer to very new account',
        contribution: 200,
      ));
    }

    final riskScore = EngineRiskScore(
      overallScore: score.clamp(0, 1000),
      confidenceScore: 0.95, // Rules have very high confidence
      contributingFactors: factors,
    );

    stopwatch.stop();

    return LayerResult(
      score: riskScore,
      trace: AnalysisTrace(
        title: 'Rule Evaluation',
        description: factors.isEmpty ? 'All safety rules passed.' : 'Violated ${factors.length} safety rules.',
        status: factors.isEmpty ? TraceStatus.success : TraceStatus.error,
        durationMs: stopwatch.elapsedMilliseconds,
        timestamp: DateTime.now(),
      ),
    );
  }
}
