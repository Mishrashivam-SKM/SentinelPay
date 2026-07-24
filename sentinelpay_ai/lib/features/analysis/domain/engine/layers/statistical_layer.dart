import 'package:sentinelpay_ai/features/analysis/domain/entities/risk_analysis_entity.dart';
import 'package:sentinelpay_ai/features/history/domain/entities/transaction_entity.dart';
import '../models/engine_risk_score.dart';
import '../models/feature_vector.dart';
import '../models/layer_result.dart';
import '../models/analysis_trace.dart';
import 'intelligence_layer.dart';

/// Layer 3: Statistical Intelligence
/// Evaluates rolling averages, percentiles, and z-scores for anomaly detection.
class StatisticalLayer implements IntelligenceLayer {
  @override
  String get layerName => 'StatisticalLayer';

  @override
  Future<LayerResult> analyze({
    required TransactionEntity transaction,
    required FeatureVector featureVector,
  }) async {
    final stopwatch = Stopwatch()..start();
    int score = 0;
    final List<RiskFactor> factors = [];

    // Z-Score anomaly
    final zScore = featureVector.amountZScore ?? 0.0;
    if (zScore > 3.0) {
      score += 300;
      factors.add(const RiskFactor(
        description: 'Amount severely deviates from personal history',
        contribution: 300,
      ));
    } else if (zScore > 2.0) {
      score += 150;
      factors.add(const RiskFactor(
        description: 'Amount moderately deviates from personal history',
        contribution: 150,
      ));
    }

    // Unusual time
    if (featureVector.isUnusualTimeOfDay) {
      score += 100;
      factors.add(const RiskFactor(
        description: 'Transaction occurring at highly unusual time',
        contribution: 100,
      ));
    }
    
    // Velocity anomaly
    if (featureVector.velocity1Hour > 5) {
      score += 250;
      factors.add(const RiskFactor(
        description: 'Extreme transaction velocity detected',
        contribution: 250,
      ));
    }

    final riskScore = EngineRiskScore(
      overallScore: score.clamp(0, 1000),
      confidenceScore: featureVector.hasSufficientHistory ? 0.85 : 0.20, 
      contributingFactors: factors,
    );
    
    stopwatch.stop();

    return LayerResult(
      score: riskScore,
      trace: AnalysisTrace(
        title: 'Statistical Analysis',
        description: featureVector.hasSufficientHistory 
          ? (factors.isEmpty ? 'Transaction aligns with personal history.' : 'Statistical anomalies detected.')
          : 'Insufficient history to perform full statistical analysis.',
        status: featureVector.hasSufficientHistory 
          ? (factors.isEmpty ? TraceStatus.success : TraceStatus.warning)
          : TraceStatus.skipped,
        durationMs: stopwatch.elapsedMilliseconds,
        timestamp: DateTime.now(),
        details: factors.map((f) => f.description).toList(),
      ),
    );
  }
}
