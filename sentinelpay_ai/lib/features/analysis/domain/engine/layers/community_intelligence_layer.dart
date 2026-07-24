import 'dart:math';
import 'package:sentinelpay_ai/features/analysis/domain/entities/risk_analysis_entity.dart';
import 'package:sentinelpay_ai/features/history/domain/entities/transaction_entity.dart';
import '../models/engine_risk_score.dart';
import '../models/feature_vector.dart';
import '../models/layer_result.dart';
import '../models/analysis_trace.dart';
import 'intelligence_layer.dart';

/// Layer 5: Community Intelligence
/// Adjusts risk based on global community flags and reputation scores.
class CommunityIntelligenceLayer implements IntelligenceLayer {
  @override
  String get layerName => 'CommunityIntelligenceLayer';

  @override
  Future<LayerResult> analyze({
    required TransactionEntity transaction,
    required FeatureVector featureVector,
  }) async {
    final stopwatch = Stopwatch()..start();
    int score = 0;
    final List<RiskFactor> factors = [];

    // Apply Time-Decay (Exponential Decay)
    // Weight = e^(-lambda * days)
    // lambda = 0.05 (approx 14 days half-life)
    double decayedScore = 0.0;
    final now = DateTime.now();

    for (final date in featureVector.communityReportDates) {
      final daysAgo = now.difference(date).inDays.clamp(0, 365);
      final weight = exp(-0.05 * daysAgo);
      decayedScore += weight;
    }

    // Convert decayed sum to a risk score contribution
    if (decayedScore > 3.0) {
      score += 400;
      factors.add(const RiskFactor(
        description: 'High number of recent community fraud reports',
        contribution: 400,
      ));
    } else if (decayedScore > 0.5) {
      score += 150;
      factors.add(RiskFactor(
        description: 'Recent community flags reported (Decayed weight: ${decayedScore.toStringAsFixed(1)})',
        contribution: 150,
      ));
    } else if (featureVector.communityFlags > 0) {
      // Stale reports only
      score += 20;
      factors.add(const RiskFactor(
        description: 'Stale community flags found (low relevance)',
        contribution: 20,
      ));
    }

    // Confidence drops if reports are mostly stale
    double confidence = featureVector.hasCommunityData ? 0.80 : 0.0;
    if (featureVector.communityFlags > 0 && decayedScore < 0.5) {
      confidence = 0.40; // Reduced confidence due to stale data
    }

    final riskScore = EngineRiskScore(
      overallScore: score.clamp(0, 1000),
      confidenceScore: confidence, 
      contributingFactors: factors,
    );

    stopwatch.stop();

    return LayerResult(
      score: riskScore,
      trace: AnalysisTrace(
        title: 'Community Intelligence',
        description: featureVector.hasCommunityData
          ? (factors.isEmpty ? 'No community flags found.' : 'Community flags detected for this beneficiary.')
          : 'Unable to fetch community intelligence.',
        status: featureVector.hasCommunityData
          ? (factors.isEmpty ? TraceStatus.success : TraceStatus.warning)
          : TraceStatus.skipped,
        durationMs: stopwatch.elapsedMilliseconds,
        timestamp: DateTime.now(),
      ),
    );
  }
}
