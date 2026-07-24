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

  factory RiskFactor.fromJson(Map<String, dynamic> json) {
    return RiskFactor(
      description: json['description'] as String,
      contribution: json['contribution'] as int,
      isCritical: json['isCritical'] as bool? ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'description': description,
      'contribution': contribution,
      'isCritical': isCritical,
    };
  }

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

  factory RiskAnalysisEntity.fromJson(Map<String, dynamic> json) {
    return RiskAnalysisEntity(
      id: json['id'] as String,
      transactionId: json['transactionId'] as String,
      riskScore: json['riskScore'] as int,
      riskLevel: RiskLevel.values.firstWhere((e) => e.toString() == 'RiskLevel.${json['riskLevel']}'),
      engineVersion: json['engineVersion'] as String,
      factors: (json['factors'] as List).map((e) => RiskFactor.fromJson(e as Map<String, dynamic>)).toList(),
      explanation: json['explanation'] != null ? RiskExplanation.fromJson(json['explanation'] as Map<String, dynamic>) : null,
      traces: (json['traces'] as List?)?.map((e) => AnalysisTrace.fromJson(e as Map<String, dynamic>)).toList() ?? [],
      totalExecutionTimeMs: json['totalExecutionTimeMs'] as int? ?? 0,
      confidenceScore: (json['confidenceScore'] as num?)?.toDouble() ?? 1.0,
      confidenceReasoning: json['confidenceReasoning'] as String? ?? '',
      createdAt: DateTime.parse(json['createdAt'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'transactionId': transactionId,
      'riskScore': riskScore,
      'riskLevel': riskLevel.toString().split('.').last,
      'engineVersion': engineVersion,
      'factors': factors.map((e) => e.toJson()).toList(),
      'explanation': explanation?.toJson(),
      'traces': traces.map((e) => e.toJson()).toList(),
      'totalExecutionTimeMs': totalExecutionTimeMs,
      'confidenceScore': confidenceScore,
      'confidenceReasoning': confidenceReasoning,
      'createdAt': createdAt.toIso8601String(),
    };
  }
}
