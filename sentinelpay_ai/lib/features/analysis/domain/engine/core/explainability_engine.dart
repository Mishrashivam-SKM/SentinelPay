import '../models/engine_risk_score.dart';
import '../models/feature_vector.dart';
import '../models/risk_explanation.dart';
import '../models/analysis_trace.dart';

/// Generates human-readable insights from raw engine scores.
class ExplainabilityEngine {
  
  /// Translates a raw fused score and feature vector into an explanation.
  (RiskExplanation, AnalysisTrace) explain(EngineRiskScore fusedScore, FeatureVector vector) {
    final stopwatch = Stopwatch()..start();
    final riskLevel = _getRiskLevel(fusedScore.overallScore);
    
    final executiveSummary = _buildSummary(riskLevel, fusedScore.overallScore);
    
    final topFactors = fusedScore.contributingFactors
        .take(3)
        .map((f) => f.description)
        .toList();
        
    final detailedReasoning = _buildReasoning(fusedScore, vector);
    
    final recommendations = _buildRecommendations(riskLevel);

    final explanation = RiskExplanation(
      executiveSummary: executiveSummary,
      topFactors: topFactors,
      detailedReasoning: detailedReasoning,
      actionableRecommendations: recommendations,
    );

    stopwatch.stop();

    final trace = AnalysisTrace(
      title: 'Explainability Engine',
      description: 'Generated localized insights and actionable recommendations.',
      status: TraceStatus.success,
      durationMs: stopwatch.elapsedMilliseconds,
      timestamp: DateTime.now(),
    );

    return (explanation, trace);
  }

  String _getRiskLevel(int score) {
    if (score >= 750) return 'Critical';
    if (score >= 500) return 'High';
    if (score >= 250) return 'Moderate';
    return 'Low';
  }

  String _buildSummary(String level, int score) {
    if (level == 'Critical' || level == 'High') {
      return 'SentinelPay AI has detected a high probability of fraud. Proceed with extreme caution.';
    } else if (level == 'Moderate') {
      return 'SentinelPay AI noticed unusual patterns in this transaction. Please review carefully.';
    }
    return 'SentinelPay AI considers this transaction safe.';
  }

  String _buildReasoning(EngineRiskScore score, FeatureVector vector) {
    if (score.overallScore >= 500) {
      return 'The AI engine flagged this transaction due to ${score.contributingFactors.length} major anomalies. '
             'The payment velocity and historical deviation metrics strongly indicate unauthorized or coercive behavior.';
    }
    return 'The transaction matches your historical financial footprint and community trust metrics are stable.';
  }

  List<String> _buildRecommendations(String level) {
    if (level == 'Critical' || level == 'High') {
      return [
        'Cancel the transaction immediately.',
        'Verify the beneficiary identity through a trusted channel.',
        'Contact your bank to lock your account.'
      ];
    } else if (level == 'Moderate') {
      return [
        'Confirm the recipient details before sending.',
        'Ask the recipient why the payment method changed.'
      ];
    }
    return [
      'Proceed safely.'
    ];
  }
}
