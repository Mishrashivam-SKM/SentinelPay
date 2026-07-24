import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:local_auth/local_auth.dart';
import 'package:fpdart/fpdart.dart';
import 'package:sentinelpay_ai/core/errors/exceptions.dart';
import 'package:sentinelpay_ai/core/errors/failures.dart';
import 'package:sentinelpay_ai/features/auth/data/datasources/auth_local_datasource.dart';
import 'package:sentinelpay_ai/features/auth/data/models/user_model.dart';
import 'package:sentinelpay_ai/features/auth/data/repositories/auth_repository_impl.dart';

@GenerateMocks([AuthLocalDataSource, LocalAuthentication])
import 'auth_repository_impl_test.mocks.dart';

void main() {
  late AuthRepositoryImpl repository;
  late MockAuthLocalDataSource mockDataSource;
  late MockLocalAuthentication mockLocalAuth;

  setUp(() {
    mockDataSource = MockAuthLocalDataSource();
    mockLocalAuth = MockLocalAuthentication();
    repository = AuthRepositoryImpl(
      localDataSource: mockDataSource,
      localAuth: mockLocalAuth,
    );
  });

  const tUserModel = UserModel(
    id: 'user-123',
    name: 'John Doe',
    isBiometricEnabled: true,
    hasCompletedOnboarding: true,
    createdAt: 1672531200000,
  );
  
  final tUserEntity = tUserModel.toEntity();

  group('getUser', () {
    test('should return UserEntity when data source returns UserModel', () async {
      when(mockDataSource.getUser()).thenAnswer((_) async => tUserModel);

      final result = await repository.getUser();

      expect(result, Right(tUserEntity));
      verify(mockDataSource.getUser());
      verifyNoMoreInteractions(mockDataSource);
    });

    test('should return DatabaseFailure when data source throws DatabaseException', () async {
      when(mockDataSource.getUser()).thenThrow(const DatabaseException('Error', 'debug details'));

      final result = await repository.getUser();

      expect(result.isLeft(), true);
      result.fold(
        (failure) {
          expect(failure, isA<DatabaseFailure>());
          expect(failure.message, 'Error');
        },
        (_) => fail('Should have returned a failure'),
      );
    });
  });

  group('saveUser', () {
    test('should return unit when save is successful', () async {
      when(mockDataSource.saveUser(any)).thenAnswer((_) async => {});

      final result = await repository.saveUser(tUserEntity);

      expect(result, const Right(unit));
      verify(mockDataSource.saveUser(tUserModel));
    });
  });

  group('authenticate', () {
    test('should return true when biometric auth is successful', () async {
      when(mockLocalAuth.canCheckBiometrics).thenAnswer((_) async => true);
      when(mockLocalAuth.authenticate(
        localizedReason: anyNamed('localizedReason'),
        options: anyNamed('options'),
      )).thenAnswer((_) async => true);

      final result = await repository.authenticate('Login');

      expect(result, const Right(true));
      verify(mockLocalAuth.authenticate(
        localizedReason: 'Login',
        options: const AuthenticationOptions(
          stickyAuth: true,
          biometricOnly: false,
        ),
      ));
    });

    test('should return AuthFailure when biometrics are not supported', () async {
      when(mockLocalAuth.canCheckBiometrics).thenAnswer((_) async => false);
      when(mockLocalAuth.isDeviceSupported()).thenAnswer((_) async => false);

      final result = await repository.authenticate('Login');

      expect(result.isLeft(), true);
      result.fold(
        (failure) => expect(failure, isA<AuthFailure>()),
        (_) => fail('Should have failed'),
      );
    });
  });
}
