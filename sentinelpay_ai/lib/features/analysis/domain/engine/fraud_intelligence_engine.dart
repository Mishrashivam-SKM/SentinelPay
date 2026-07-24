import 'package:sentinelpay_ai/features/history/domain/entities/transaction_entity.dart';
import 'package:sentinelpay_ai/core/constants/risk_levels.dart';
import 'package:sentinelpay_ai/features/analysis/domain/engine/models/analysis_session.dart';
import 'package:sentinelpay_ai/features/analysis/domain/entities/risk_analysis_entity.dart';
import 'package:uuid/uuid.dart';
import 'core/confidence_engine.dart';
import 'core/explainability_engine.dart';
import 'core/risk_fusion_engine.dart';
import 'layers/community_intelligence_layer.dart';
import 'layers/device_intelligence_layer.dart';
import 'layers/feature_extraction_layer.dart';
import 'layers/intelligence_layer.dart';
import 'layers/rule_based_layer.dart';
import 'layers/statistical_layer.dart';
import 'models/layer_result.dart';
import 'models/analysis_trace.dart';
import 'package:sentinelpay_ai/features/history/domain/repositories/transaction_repository.dart';

/// The Facade orchestrating the 5-layer Hybrid Fraud Intelligence pipeline.
/// This acts as the primary UseCase for transaction risk analysis.
class FraudIntelligenceEngine {
  final FeatureExtractionLayer _featureExtractor;
  final List<IntelligenceLayer> _layers;
  final RiskFusionEngine _fusionEngine;
  final ExplainabilityEngine _explainabilityEngine;
  final ConfidenceEngine _confidenceEngine;

  FraudIntelligenceEngine(TransactionRepository transactionRepository, {
    FeatureExtractionLayer? featureExtractor,
    List<IntelligenceLayer>? layers,
    RiskFusionEngine? fusionEngine,
    ExplainabilityEngine? explainabilityEngine,
    ConfidenceEngine? confidenceEngine,
  })  : _featureExtractor = featureExtractor ?? FeatureExtractionLayer(transactionRepository),
        _layers = layers ?? [
          RuleBasedLayer(),
          StatisticalLayer(),
          DeviceIntelligenceLayer(),
          CommunityIntelligenceLayer(),
        ],
        _fusionEngine = fusionEngine ?? RiskFusionEngine(),
        _explainabilityEngine = explainabilityEngine ?? ExplainabilityEngine(),
        _confidenceEngine = confidenceEngine ?? ConfidenceEngine();

  /// Analyzes a transaction and returns a unified AnalysisSession.
  Future<AnalysisSession> analyzeTransaction(TransactionEntity transaction) async {
    final mainStopwatch = Stopwatch()..start();
    final List<AnalysisTrace> allTraces = [];

    // 1. Extract Features
    final featureExtractionResult = await _featureExtractor.extractFeatures(transaction);
    final featureVector = featureExtractionResult.vector;
    allTraces.add(featureExtractionResult.trace);

    // 2. Execute Intelligence Layers Concurrently
    final List<Future<LayerResult>> layerFutures = _layers
        .map((layer) => layer.analyze(
              transaction: transaction,
              featureVector: featureVector,
            ))
        .toList();

    final List<LayerResult> layerResults = await Future.wait(layerFutures);
    for (var r in layerResults) {
      allTraces.add(r.trace);
    }

    // 3. Fuse Results
    final (fusedScore, fusionTrace) = _fusionEngine.fuse(layerResults);
    allTraces.add(fusionTrace);

    // 4. Calculate Confidence
    final (confidence, reasoning, confidenceTrace) = _confidenceEngine.evaluateConfidence(
      vector: featureVector, 
      layerResults: layerResults, 
      fusionScore: fusedScore,
    );
    allTraces.add(confidenceTrace);

    // 5. Generate Explainability
    final (explanation, expTrace) = _explainabilityEngine.explain(fusedScore, featureVector);
    allTraces.add(expTrace);

    mainStopwatch.stop();

    // 6. Map to Domain Entity
    final riskAnalysis = RiskAnalysisEntity(
      id: 'ra-${transaction.id}',
      transactionId: transaction.id,
      riskScore: fusedScore.overallScore,
      riskLevel: _mapScoreToLevel(fusedScore.overallScore),
      engineVersion: '2.0.0', // M4 Refined
      factors: fusedScore.contributingFactors,
      explanation: explanation,
      traces: allTraces,
      totalExecutionTimeMs: mainStopwatch.elapsedMilliseconds,
      confidenceScore: confidence,
      confidenceReasoning: reasoning,
      createdAt: DateTime.now(),
    );

    return AnalysisSession(
      id: const Uuid().v4(),
      transactionId: transaction.id,
      riskAnalysisId: riskAnalysis.id,
      engineVersion: '2.0.0',
      rulesetVersion: '1.0.0',
      startedAt: DateTime.now().subtract(Duration(milliseconds: mainStopwatch.elapsedMilliseconds)),
      completedAt: DateTime.now(),
      executionTimeMs: mainStopwatch.elapsedMilliseconds,
      riskLevel: riskAnalysis.riskLevel.toString().split('.').last.toUpperCase(),
      riskScore: riskAnalysis.riskScore,
      confidenceScore: riskAnalysis.confidenceScore,
      userDecision: null, // Pending user input
      featureVector: featureVector,
      riskAnalysis: riskAnalysis,
      analysisTrace: allTraces,
      confidenceBreakdown: {'fusion': confidence}, // Simplified for now
      intelligenceSources: ['rule_based', 'statistical', 'device_intelligence', 'community_intelligence'],
      metadata: {},
      createdAt: DateTime.now(),
    );
  }

  RiskLevel _mapScoreToLevel(int score) {
    if (score >= 750) return RiskLevel.critical;
    if (score >= 500) return RiskLevel.high;
    if (score >= 250) return RiskLevel.medium;
    return RiskLevel.low;
  }
}
