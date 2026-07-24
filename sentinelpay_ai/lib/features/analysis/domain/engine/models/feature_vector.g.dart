// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'feature_vector.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$FeatureVectorImpl _$$FeatureVectorImplFromJson(Map<String, dynamic> json) =>
    _$FeatureVectorImpl(
      amountZScore: (json['amountZScore'] as num?)?.toDouble(),
      amountPercentile: (json['amountPercentile'] as num?)?.toDouble(),
      velocity1Hour: (json['velocity1Hour'] as num?)?.toInt() ?? 0,
      velocity24Hours: (json['velocity24Hours'] as num?)?.toInt() ?? 0,
      isUnusualTimeOfDay: json['isUnusualTimeOfDay'] as bool? ?? false,
      communityFlags: (json['communityFlags'] as num?)?.toInt() ?? 0,
      beneficiaryAgeDays: (json['beneficiaryAgeDays'] as num?)?.toInt() ?? 365,
      isNewDevice: json['isNewDevice'] as bool? ?? false,
      deviceTrustScore: (json['deviceTrustScore'] as num?)?.toDouble() ?? 1.0,
      hasSufficientHistory: json['hasSufficientHistory'] as bool? ?? false,
      hasCommunityData: json['hasCommunityData'] as bool? ?? false,
      communityReportDates: (json['communityReportDates'] as List<dynamic>?)
              ?.map((e) => DateTime.parse(e as String))
              .toList() ??
          const [],
    );

Map<String, dynamic> _$$FeatureVectorImplToJson(_$FeatureVectorImpl instance) =>
    <String, dynamic>{
      'amountZScore': instance.amountZScore,
      'amountPercentile': instance.amountPercentile,
      'velocity1Hour': instance.velocity1Hour,
      'velocity24Hours': instance.velocity24Hours,
      'isUnusualTimeOfDay': instance.isUnusualTimeOfDay,
      'communityFlags': instance.communityFlags,
      'beneficiaryAgeDays': instance.beneficiaryAgeDays,
      'isNewDevice': instance.isNewDevice,
      'deviceTrustScore': instance.deviceTrustScore,
      'hasSufficientHistory': instance.hasSufficientHistory,
      'hasCommunityData': instance.hasCommunityData,
      'communityReportDates': instance.communityReportDates
          .map((e) => e.toIso8601String())
          .toList(),
    };
