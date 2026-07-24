// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'transaction_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$TransactionModelImpl _$$TransactionModelImplFromJson(
        Map<String, dynamic> json) =>
    _$TransactionModelImpl(
      id: json['id'] as String,
      upiId: json['upi_id'] as String,
      amount: (json['amount'] as num).toDouble(),
      status: json['status'] as String,
      timestamp: (json['timestamp'] as num).toInt(),
      riskAnalysisId: json['risk_analysis_id'] as String?,
      isReported: json['is_reported'] == null
          ? false
          : const BooleanConverter()
              .fromJson((json['is_reported'] as num).toInt()),
    );

Map<String, dynamic> _$$TransactionModelImplToJson(
        _$TransactionModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'upi_id': instance.upiId,
      'amount': instance.amount,
      'status': instance.status,
      'timestamp': instance.timestamp,
      'risk_analysis_id': instance.riskAnalysisId,
      'is_reported': const BooleanConverter().toJson(instance.isReported),
    };
