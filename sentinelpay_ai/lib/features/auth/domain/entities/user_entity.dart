import 'package:equatable/equatable.dart';

/// User entity representing the current logged-in user profile and settings
class UserEntity extends Equatable {
  final String id;
  final String name;
  final bool isBiometricEnabled;
  final bool hasCompletedOnboarding;
  final DateTime createdAt;

  const UserEntity({
    required this.id,
    required this.name,
    required this.isBiometricEnabled,
    required this.hasCompletedOnboarding,
    required this.createdAt,
  });

  @override
  List<Object?> get props => [
        id,
        name,
        isBiometricEnabled,
        hasCompletedOnboarding,
        createdAt,
      ];
}
