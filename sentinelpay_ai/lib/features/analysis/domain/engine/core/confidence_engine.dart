import '../models/engine_risk_score.dart';
import '../models/layer_result.dart';
import '../models/analysis_trace.dart';
import '../models/feature_vector.dart';

/// Evaluates confidence across all intelligence signals and layers.
class ConfidenceEngine {
  
  /// Computes a unified confidence score (0.0 to 1.0) and provides a reasoning string.
  (double, String, AnalysisTrace) evaluateConfidence({
    required FeatureVector vector,
    required List<LayerResult> layerResults,
    required EngineRiskScore fusionScore,
  }) {
    final stopwatch = Stopwatch()..start();
    
    double confidence = 1.0;
    final List<String> reasoning = [];

    // 1. Historical Data Availability
    if (!vector.hasSufficientHistory) {
      confidence -= 0.30;
      reasoning.add('Insufficient transaction history (-30%)');
    }

    // 2. Community Data Availability
    if (!vector.hasCommunityData) {
      confidence -= 0.15;
      reasoning.add('Community data unavailable (-15%)');
    }

    // 3. Device Trust
    if (vector.deviceTrustScore < 0.8) {
      confidence -= (1.0 - vector.deviceTrustScore) * 0.2;
      reasoning.add('Low device trust (-${((1.0 - vector.deviceTrustScore) * 20).toStringAsFixed(0)}%)');
    }

    // 4. Layer Agreement (Conflict Detection)
    // If one layer returns extremely high risk (e.g. Rule > 800) but another returns 0,
    // they are in conflict.
    final scores = layerResults.map((l) => l.score.overallScore).toList();
    if (scores.isNotEmpty) {
      final maxScore = scores.reduce((a, b) => a > b ? a : b);
      final minScore = scores.reduce((a, b) => a < b ? a : b);
      if (maxScore > 500 && minScore < 100) {
         confidence -= 0.20;
         reasoning.add('High conflict between intelligence layers (-20%)');
      }
    }

    confidence = confidence.clamp(0.0, 1.0);
    
    if (reasoning.isEmpty) {
      reasoning.add('All intelligence signals strongly agree.');
    }

    stopwatch.stop();

    final trace = AnalysisTrace(
      title: 'Confidence Evaluation',
      description: 'Calculated ${ (confidence * 100).toInt() }% confidence score based on ${layerResults.length} signals.',
      status: confidence > 0.7 ? TraceStatus.success : TraceStatus.warning,
      durationMs: stopwatch.elapsedMilliseconds,
      timestamp: DateTime.now(),
    );

    return (confidence, reasoning.join('. '), trace);
  }
}
