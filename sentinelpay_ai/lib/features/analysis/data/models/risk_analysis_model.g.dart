// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'risk_analysis_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$RiskFactorModelImpl _$$RiskFactorModelImplFromJson(
        Map<String, dynamic> json) =>
    _$RiskFactorModelImpl(
      description: json['description'] as String,
      contribution: (json['contribution'] as num).toInt(),
      isCritical: json['is_critical'] as bool? ?? false,
    );

Map<String, dynamic> _$$RiskFactorModelImplToJson(
        _$RiskFactorModelImpl instance) =>
    <String, dynamic>{
      'description': instance.description,
      'contribution': instance.contribution,
      'is_critical': instance.isCritical,
    };

_$RiskAnalysisModelImpl _$$RiskAnalysisModelImplFromJson(
        Map<String, dynamic> json) =>
    _$RiskAnalysisModelImpl(
      id: json['id'] as String,
      transactionId: json['transaction_id'] as String,
      riskScore: (json['risk_score'] as num).toInt(),
      riskLevelStr: json['risk_level'] as String,
      engineVersion: json['engine_version'] as String,
      factorsJson: json['factors_json'] as String,
      explanationJson: json['explanation_json'] as String?,
      tracesJson: json['traces_json'] as String? ?? '[]',
      totalExecutionTimeMs:
          (json['total_execution_time_ms'] as num?)?.toInt() ?? 0,
      confidenceScore: (json['confidence_score'] as num?)?.toDouble() ?? 1.0,
      confidenceReasoning: json['confidence_reasoning'] as String? ?? '',
      createdAt: (json['created_at'] as num).toInt(),
    );

Map<String, dynamic> _$$RiskAnalysisModelImplToJson(
        _$RiskAnalysisModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'transaction_id': instance.transactionId,
      'risk_score': instance.riskScore,
      'risk_level': instance.riskLevelStr,
      'engine_version': instance.engineVersion,
      'factors_json': instance.factorsJson,
      'explanation_json': instance.explanationJson,
      'traces_json': instance.tracesJson,
      'total_execution_time_ms': instance.totalExecutionTimeMs,
      'confidence_score': instance.confidenceScore,
      'confidence_reasoning': instance.confidenceReasoning,
      'created_at': instance.createdAt,
    };
