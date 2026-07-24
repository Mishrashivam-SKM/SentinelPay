import 'package:fpdart/fpdart.dart';
import '../../../../core/errors/failures.dart';
import '../entities/user_entity.dart';

/// Repository interface for User Authentication state
abstract class AuthRepository {
  /// Get current user profile
  Future<Either<Failure, UserEntity?>> getUser();

  /// Create or update user profile
  Future<Either<Failure, Unit>> saveUser(UserEntity user);

  /// Authenticate using local biometrics or PIN
  Future<Either<Failure, bool>> authenticate(String reason);
}
