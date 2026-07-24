// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'risk_explanation.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$RiskExplanationImpl _$$RiskExplanationImplFromJson(
        Map<String, dynamic> json) =>
    _$RiskExplanationImpl(
      executiveSummary: json['executiveSummary'] as String,
      topFactors: (json['topFactors'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      detailedReasoning: json['detailedReasoning'] as String,
      actionableRecommendations:
          (json['actionableRecommendations'] as List<dynamic>?)
                  ?.map((e) => e as String)
                  .toList() ??
              const [],
    );

Map<String, dynamic> _$$RiskExplanationImplToJson(
        _$RiskExplanationImpl instance) =>
    <String, dynamic>{
      'executiveSummary': instance.executiveSummary,
      'topFactors': instance.topFactors,
      'detailedReasoning': instance.detailedReasoning,
      'actionableRecommendations': instance.actionableRecommendations,
    };
