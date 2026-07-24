import '../../entities/risk_analysis_entity.dart';
import '../models/engine_risk_score.dart';
import '../models/layer_result.dart';
import '../models/analysis_trace.dart';

/// Core engine that fuses scores from multiple Intelligence Layers.
/// Resolves conflicts and applies weighted aggregations.
class RiskFusionEngine {
  
  /// FUSION STRATEGY:
  /// 1. Missing Signals: Layers that skip processing (TraceStatus.skipped) are ignored.
  /// 2. Confidence Score Weighting: Each layer's score is weighted by its own confidence. 
  /// 3. Conflicting Signals: Handled dynamically. If RuleBasedLayer indicates absolute fraud (>800, high confidence), it can short-circuit. Otherwise, conflicts naturally balance out via weighted average.
  /// 4. Final Risk Score: Weighted average of participating layer scores.
  (EngineRiskScore, AnalysisTrace) fuse(List<LayerResult> layerResults) {
    final stopwatch = Stopwatch()..start();

    if (layerResults.isEmpty) {
      stopwatch.stop();
      return (
        const EngineRiskScore(
          overallScore: 0,
          confidenceScore: 1.0,
          contributingFactors: [],
        ),
        AnalysisTrace(
          title: 'Risk Fusion',
          description: 'No intelligence layers provided.',
          status: TraceStatus.skipped,
          durationMs: stopwatch.elapsedMilliseconds,
          timestamp: DateTime.now(),
        )
      );
    }

    double totalWeightedScore = 0.0;
    double weightSum = 0.0;
    int participatingLayers = 0;
    final List<RiskFactor> allFactors = [];

    for (final result in layerResults) {
      // Ignore layers that were skipped (e.g., due to missing data)
      if (result.trace.status == TraceStatus.skipped) {
        continue;
      }
      
      final score = result.score;

      // Absolute short-circuit: Known deterministic fraud
      if (score.overallScore >= 800 && score.confidenceScore >= 0.95 && result.trace.title == 'Rule Evaluation') {
         // Could return early here, but for trace generation, we continue and heavily weight it.
         totalWeightedScore += score.overallScore * 10.0; // Overpower
         weightSum += 10.0;
      } else {
         final weight = score.confidenceScore;
         totalWeightedScore += score.overallScore * weight;
         weightSum += weight;
      }
      
      participatingLayers++;
      allFactors.addAll(score.contributingFactors);
    }

    int fusedScore = 0;
    if (weightSum > 0) {
      fusedScore = (totalWeightedScore / weightSum).round().clamp(0, 1000);
    }

    // Sort factors by highest contribution
    allFactors.sort((a, b) => b.contribution.compareTo(a.contribution));
    
    // Deduplicate factors by description
    final uniqueFactors = <RiskFactor>{};
    for (var f in allFactors) {
      final bool exists = uniqueFactors.any((element) => element.description == f.description);
      if (!exists) uniqueFactors.add(f);
    }

    final riskScore = EngineRiskScore(
      overallScore: fusedScore,
      confidenceScore: weightSum / (participatingLayers == 0 ? 1 : participatingLayers), // Initial raw fusion confidence. Real confidence is overridden by ConfidenceEngine later.
      contributingFactors: uniqueFactors.take(5).toList(),
    );

    stopwatch.stop();
    
    final trace = AnalysisTrace(
      title: 'Risk Fusion',
      description: 'Successfully fused signals from $participatingLayers intelligence layers.',
      status: TraceStatus.success,
      durationMs: stopwatch.elapsedMilliseconds,
      timestamp: DateTime.now(),
    );

    return (riskScore, trace);
  }
}
