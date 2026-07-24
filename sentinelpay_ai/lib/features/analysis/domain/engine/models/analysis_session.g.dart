// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'analysis_session.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$AnalysisSessionImpl _$$AnalysisSessionImplFromJson(
        Map<String, dynamic> json) =>
    _$AnalysisSessionImpl(
      id: json['id'] as String,
      transactionId: json['transactionId'] as String,
      riskAnalysisId: json['riskAnalysisId'] as String,
      engineVersion: json['engineVersion'] as String,
      rulesetVersion: json['rulesetVersion'] as String,
      startedAt: DateTime.parse(json['startedAt'] as String),
      completedAt: DateTime.parse(json['completedAt'] as String),
      executionTimeMs: (json['executionTimeMs'] as num).toInt(),
      riskLevel: json['riskLevel'] as String,
      riskScore: (json['riskScore'] as num).toInt(),
      confidenceScore: (json['confidenceScore'] as num).toDouble(),
      userDecision: json['userDecision'] as String?,
      featureVector:
          FeatureVector.fromJson(json['featureVector'] as Map<String, dynamic>),
      riskAnalysis: RiskAnalysisEntity.fromJson(
          json['riskAnalysis'] as Map<String, dynamic>),
      analysisTrace: (json['analysisTrace'] as List<dynamic>)
          .map((e) => AnalysisTrace.fromJson(e as Map<String, dynamic>))
          .toList(),
      confidenceBreakdown:
          (json['confidenceBreakdown'] as Map<String, dynamic>).map(
        (k, e) => MapEntry(k, (e as num).toDouble()),
      ),
      intelligenceSources: (json['intelligenceSources'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      metadata: json['metadata'] as Map<String, dynamic>,
      createdAt: DateTime.parse(json['createdAt'] as String),
    );

Map<String, dynamic> _$$AnalysisSessionImplToJson(
        _$AnalysisSessionImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'transactionId': instance.transactionId,
      'riskAnalysisId': instance.riskAnalysisId,
      'engineVersion': instance.engineVersion,
      'rulesetVersion': instance.rulesetVersion,
      'startedAt': instance.startedAt.toIso8601String(),
      'completedAt': instance.completedAt.toIso8601String(),
      'executionTimeMs': instance.executionTimeMs,
      'riskLevel': instance.riskLevel,
      'riskScore': instance.riskScore,
      'confidenceScore': instance.confidenceScore,
      'userDecision': instance.userDecision,
      'featureVector': instance.featureVector,
      'riskAnalysis': instance.riskAnalysis,
      'analysisTrace': instance.analysisTrace,
      'confidenceBreakdown': instance.confidenceBreakdown,
      'intelligenceSources': instance.intelligenceSources,
      'metadata': instance.metadata,
      'createdAt': instance.createdAt.toIso8601String(),
    };
