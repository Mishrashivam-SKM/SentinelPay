// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$UserModelImpl _$$UserModelImplFromJson(Map<String, dynamic> json) =>
    _$UserModelImpl(
      id: json['id'] as String,
      name: json['name'] as String,
      isBiometricEnabled: const BooleanConverter()
          .fromJson((json['is_biometric_enabled'] as num).toInt()),
      hasCompletedOnboarding: const BooleanConverter()
          .fromJson((json['has_completed_onboarding'] as num).toInt()),
      createdAt: (json['created_at'] as num).toInt(),
    );

Map<String, dynamic> _$$UserModelImplToJson(_$UserModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'is_biometric_enabled':
          const BooleanConverter().toJson(instance.isBiometricEnabled),
      'has_completed_onboarding':
          const BooleanConverter().toJson(instance.hasCompletedOnboarding),
      'created_at': instance.createdAt,
    };
