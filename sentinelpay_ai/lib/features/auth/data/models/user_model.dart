import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/user_entity.dart';
import '../../../../core/utils/boolean_converter.dart';

part 'user_model.g.dart';
part 'user_model.freezed.dart';

@freezed
class UserModel with _$UserModel {
  const UserModel._();

  const factory UserModel({
    required String id,
    required String name,
    @JsonKey(name: 'is_biometric_enabled') @BooleanConverter() required bool isBiometricEnabled,
    @JsonKey(name: 'has_completed_onboarding') @BooleanConverter() required bool hasCompletedOnboarding,
    @JsonKey(name: 'created_at') required int createdAt,
  }) = _UserModel;

  factory UserModel.fromJson(Map<String, dynamic> json) => _$UserModelFromJson(json);

  /// Convert to Domain Entity
  UserEntity toEntity() {
    return UserEntity(
      id: id,
      name: name,
      isBiometricEnabled: isBiometricEnabled,
      hasCompletedOnboarding: hasCompletedOnboarding,
      createdAt: DateTime.fromMillisecondsSinceEpoch(createdAt),
    );
  }

  /// Create from Domain Entity
  factory UserModel.fromEntity(UserEntity entity) {
    return UserModel(
      id: entity.id,
      name: entity.name,
      isBiometricEnabled: entity.isBiometricEnabled,
      hasCompletedOnboarding: entity.hasCompletedOnboarding,
      createdAt: entity.createdAt.millisecondsSinceEpoch,
    );
  }
}
