import 'package:sentinelpay_ai/features/analysis/domain/entities/risk_analysis_entity.dart';
import 'package:sentinelpay_ai/features/history/domain/entities/transaction_entity.dart';
import '../models/engine_risk_score.dart';
import '../models/feature_vector.dart';
import '../models/layer_result.dart';
import '../models/analysis_trace.dart';
import 'intelligence_layer.dart';

/// Layer 4: Device Intelligence
/// Evaluates the device trust score (e.g., VPN usage, rooted device, location spoofing).
class DeviceIntelligenceLayer implements IntelligenceLayer {
  @override
  String get layerName => 'DeviceIntelligenceLayer';

  @override
  Future<LayerResult> analyze({
    required TransactionEntity transaction,
    required FeatureVector featureVector,
  }) async {
    final stopwatch = Stopwatch()..start();
    int score = 0;
    final List<RiskFactor> factors = [];

    // If device trust is low, add high risk
    if (featureVector.deviceTrustScore < 0.5) {
      score += 200;
      factors.add(const RiskFactor(
        description: 'Compromised or low-trust device environment',
        contribution: 200,
      ));
    } else if (featureVector.deviceTrustScore < 0.8) {
      score += 50;
      factors.add(const RiskFactor(
        description: 'Slightly anomalous device behavior',
        contribution: 50,
      ));
    }

    if (featureVector.isNewDevice) {
      score += 100;
      factors.add(const RiskFactor(
        description: 'Transaction originating from a new, unrecognized device',
        contribution: 100,
      ));
    }

    final riskScore = EngineRiskScore(
      overallScore: score.clamp(0, 1000),
      confidenceScore: 0.90, 
      contributingFactors: factors,
    );

    stopwatch.stop();

    return LayerResult(
      score: riskScore,
      trace: AnalysisTrace(
        title: 'Device Intelligence',
        description: factors.isEmpty ? 'Device environment trusted.' : 'Low trust device environment detected.',
        status: factors.isEmpty ? TraceStatus.success : TraceStatus.warning,
        durationMs: stopwatch.elapsedMilliseconds,
        timestamp: DateTime.now(),
      ),
    );
  }
}
