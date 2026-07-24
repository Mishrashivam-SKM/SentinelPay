import 'package:equatable/equatable.dart';
import '../../../../core/constants/risk_levels.dart';
import '../engine/models/risk_explanation.dart';
import '../engine/models/analysis_trace.dart';

/// Risk Factor representing a single signal that contributed to the final score
class RiskFactor extends Equatable {
  final String description;
  final int contribution; // Positive increases risk, negative decreases
  final bool isCritical;

  const RiskFactor({
    required this.description,
    required this.contribution,
    this.isCritical = false,
  });

  @override
  List<Object?> get props => [description, contribution, isCritical];
}

/// Core domain entity for a Fraud Analysis result
class RiskAnalysisEntity extends Equatable {
  final String id;
  final String transactionId;
  final int riskScore; // 0-1000
  final RiskLevel riskLevel;
  final String engineVersion;
  final List<RiskFactor> factors;
  final RiskExplanation? explanation;
  final List<AnalysisTrace> traces;
  final int totalExecutionTimeMs;
  final double confidenceScore;
  final String confidenceReasoning;
  final DateTime createdAt;

  const RiskAnalysisEntity({
    required this.id,
    required this.transactionId,
    required this.riskScore,
    required this.riskLevel,
    required this.engineVersion,
    required this.factors,
    this.explanation,
    this.traces = const [],
    this.totalExecutionTimeMs = 0,
    this.confidenceScore = 1.0,
    this.confidenceReasoning = '',
    required this.createdAt,
  });

  @override
  List<Object?> get props => [
        id,
        transactionId,
        riskScore,
        riskLevel,
        engineVersion,
        factors,
        explanation,
        traces,
        totalExecutionTimeMs,
        confidenceScore,
        confidenceReasoning,
        createdAt,
      ];
}
