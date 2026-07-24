// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'analysis_trace.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$AnalysisTraceImpl _$$AnalysisTraceImplFromJson(Map<String, dynamic> json) =>
    _$AnalysisTraceImpl(
      title: json['title'] as String,
      description: json['description'] as String,
      status: $enumDecode(_$TraceStatusEnumMap, json['status']),
      durationMs: (json['durationMs'] as num).toInt(),
      timestamp: DateTime.parse(json['timestamp'] as String),
      details: (json['details'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
    );

Map<String, dynamic> _$$AnalysisTraceImplToJson(_$AnalysisTraceImpl instance) =>
    <String, dynamic>{
      'title': instance.title,
      'description': instance.description,
      'status': _$TraceStatusEnumMap[instance.status]!,
      'durationMs': instance.durationMs,
      'timestamp': instance.timestamp.toIso8601String(),
      'details': instance.details,
    };

const _$TraceStatusEnumMap = {
  TraceStatus.success: 'success',
  TraceStatus.warning: 'warning',
  TraceStatus.error: 'error',
  TraceStatus.skipped: 'skipped',
};
