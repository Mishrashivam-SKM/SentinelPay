import 'analysis_trace.dart';
import 'engine_risk_score.dart';

/// Wraps the result of an Intelligence Layer along with its execution trace.
class LayerResult {
  final EngineRiskScore score;
  final AnalysisTrace trace;

  const LayerResult({
    required this.score,
    required this.trace,
  });
}
