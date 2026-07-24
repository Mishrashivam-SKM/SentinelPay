import 'package:fpdart/fpdart.dart';
import 'package:local_auth/local_auth.dart';
import '../../../../core/errors/exceptions.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/utils/logger.dart';
import '../../domain/entities/user_entity.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_local_datasource.dart';
import '../models/user_model.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthLocalDataSource localDataSource;
  final LocalAuthentication localAuth;

  AuthRepositoryImpl({
    required this.localDataSource,
    required this.localAuth,
  });

  @override
  Future<Either<Failure, UserEntity?>> getUser() async {
    try {
      final model = await localDataSource.getUser();
      return Right(model?.toEntity());
    } on DatabaseException catch (e) {
      AppLogger.e('DatabaseException in getUser: ${e.message}', e);
      return Left(DatabaseFailure(e.message, e.debugMessage));
    } catch (e) {
      AppLogger.e('Unknown error in getUser', e);
      return Left(DatabaseFailure('Unknown database error', e.toString()));
    }
  }

  @override
  Future<Either<Failure, Unit>> saveUser(UserEntity user) async {
    try {
      final model = UserModel.fromEntity(user);
      await localDataSource.saveUser(model);
      return const Right(unit);
    } on DatabaseException catch (e) {
      AppLogger.e('DatabaseException in saveUser: ${e.message}', e);
      return Left(DatabaseFailure(e.message, e.debugMessage));
    } catch (e) {
      AppLogger.e('Unknown error in saveUser', e);
      return Left(DatabaseFailure('Unknown database error', e.toString()));
    }
  }

  @override
  Future<Either<Failure, bool>> authenticate(String reason) async {
    try {
      final canAuthenticateWithBiometrics = await localAuth.canCheckBiometrics;
      final canAuthenticate = canAuthenticateWithBiometrics || await localAuth.isDeviceSupported();

      if (!canAuthenticate) {
        return const Left(AuthFailure('Biometric authentication not supported on this device.'));
      }

      final authenticated = await localAuth.authenticate(
        localizedReason: reason,
        options: const AuthenticationOptions(
          stickyAuth: true,
          biometricOnly: false, // Fallback to PIN/Password
        ),
      );

      return Right(authenticated);
    } catch (e) {
      AppLogger.e('Auth exception in authenticate', e);
      return Left(AuthFailure('Authentication process failed.', e.toString()));
    }
  }
}
