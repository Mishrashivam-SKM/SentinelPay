import 'dart:convert';
import 'package:freezed_annotation/freezed_annotation.dart';
import '../../../../core/constants/risk_levels.dart';
import '../../domain/entities/risk_analysis_entity.dart';
import '../../domain/engine/models/risk_explanation.dart';
import '../../domain/engine/models/analysis_trace.dart';

part 'risk_analysis_model.g.dart';
part 'risk_analysis_model.freezed.dart';

@freezed
class RiskFactorModel with _$RiskFactorModel {
  const RiskFactorModel._();

  const factory RiskFactorModel({
    required String description,
    required int contribution,
    @Default(false) @JsonKey(name: 'is_critical') bool isCritical,
  }) = _RiskFactorModel;

  factory RiskFactorModel.fromJson(Map<String, dynamic> json) =>
      _$RiskFactorModelFromJson(json);

  RiskFactor toEntity() => RiskFactor(
        description: description,
        contribution: contribution,
        isCritical: isCritical,
      );

  factory RiskFactorModel.fromEntity(RiskFactor entity) => RiskFactorModel(
        description: entity.description,
        contribution: entity.contribution,
        isCritical: entity.isCritical,
      );
}

@freezed
class RiskAnalysisModel with _$RiskAnalysisModel {
  const RiskAnalysisModel._();

  const factory RiskAnalysisModel({
    required String id,
    @JsonKey(name: 'transaction_id') required String transactionId,
    @JsonKey(name: 'risk_score') required int riskScore,
    @JsonKey(name: 'risk_level') required String riskLevelStr,
    @JsonKey(name: 'engine_version') required String engineVersion,
    @JsonKey(name: 'factors_json') required String factorsJson,
    @JsonKey(name: 'explanation_json') String? explanationJson,
    @JsonKey(name: 'traces_json') @Default('[]') String tracesJson,
    @JsonKey(name: 'total_execution_time_ms') @Default(0) int totalExecutionTimeMs,
    @JsonKey(name: 'confidence_score') @Default(1.0) double confidenceScore,
    @JsonKey(name: 'confidence_reasoning') @Default('') String confidenceReasoning,
    @JsonKey(name: 'created_at') required int createdAt,
  }) = _RiskAnalysisModel;

  factory RiskAnalysisModel.fromJson(Map<String, dynamic> json) =>
      _$RiskAnalysisModelFromJson(json);

  RiskAnalysisEntity toEntity() {
    final factorsList = (jsonDecode(factorsJson) as List)
        .map((e) => RiskFactorModel.fromJson(e as Map<String, dynamic>).toEntity())
        .toList();

    final tracesList = (jsonDecode(tracesJson) as List)
        .map((e) => AnalysisTrace.fromJson(e as Map<String, dynamic>))
        .toList();

    return RiskAnalysisEntity(
      id: id,
      transactionId: transactionId,
      riskScore: riskScore,
      riskLevel: RiskLevel.values.firstWhere(
        (e) => e.name == riskLevelStr,
        orElse: () => RiskLevel.high,
      ),
      engineVersion: engineVersion,
      factors: factorsList,
      explanation: explanationJson != null 
          ? RiskExplanation.fromJson(jsonDecode(explanationJson!) as Map<String, dynamic>)
          : null,
      traces: tracesList,
      totalExecutionTimeMs: totalExecutionTimeMs,
      confidenceScore: confidenceScore,
      confidenceReasoning: confidenceReasoning,
      createdAt: DateTime.fromMillisecondsSinceEpoch(createdAt),
    );
  }

  factory RiskAnalysisModel.fromEntity(RiskAnalysisEntity entity) {
    final factorsModels =
        entity.factors.map((f) => RiskFactorModel.fromEntity(f).toJson()).toList();

    final tracesModels = 
        entity.traces.map((t) => t.toJson()).toList();

    return RiskAnalysisModel(
      id: entity.id,
      transactionId: entity.transactionId,
      riskScore: entity.riskScore,
      riskLevelStr: entity.riskLevel.name,
      engineVersion: entity.engineVersion,
      factorsJson: jsonEncode(factorsModels),
      explanationJson: entity.explanation != null 
          ? jsonEncode(entity.explanation!.toJson())
          : null,
      tracesJson: jsonEncode(tracesModels),
      totalExecutionTimeMs: entity.totalExecutionTimeMs,
      confidenceScore: entity.confidenceScore,
      confidenceReasoning: entity.confidenceReasoning,
      createdAt: entity.createdAt.millisecondsSinceEpoch,
    );
  }
}
