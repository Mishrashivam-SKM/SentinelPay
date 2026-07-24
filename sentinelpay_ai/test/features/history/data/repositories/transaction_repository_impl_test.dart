import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:fpdart/fpdart.dart';
import 'package:sentinelpay_ai/core/errors/exceptions.dart';
import 'package:sentinelpay_ai/core/errors/failures.dart';
import 'package:sentinelpay_ai/features/history/data/datasources/transaction_local_datasource.dart';
import 'package:sentinelpay_ai/features/history/data/models/transaction_model.dart';
import 'package:sentinelpay_ai/features/history/domain/entities/transaction_entity.dart';
import 'package:sentinelpay_ai/features/history/data/repositories/transaction_repository_impl.dart';

@GenerateMocks([TransactionLocalDataSource])
import 'transaction_repository_impl_test.mocks.dart';

void main() {
  late TransactionRepositoryImpl repository;
  late MockTransactionLocalDataSource mockDataSource;

  setUp(() {
    mockDataSource = MockTransactionLocalDataSource();
    repository = TransactionRepositoryImpl(localDataSource: mockDataSource);
  });

  const tTransactionModel = TransactionModel(
    id: 'txn-123',
    upiId: 'merchant@upi',
    amount: 150.0,
    status: 'pending',
    timestamp: 1672531200000,
  );
  
  final tTransactionEntity = tTransactionModel.toEntity();

  group('getTransactions', () {
    test('should return list of entities when successful', () async {
      when(mockDataSource.getTransactions(any, any))
          .thenAnswer((_) async => [tTransactionModel]);

      final result = await repository.getTransactions(limit: 10, offset: 0);

      expect(result.isRight(), true);
      result.match((l) => fail('Expected Right'), (r) => expect(r, [tTransactionEntity]));
      verify(mockDataSource.getTransactions(10, 0));
    });

    test('should return DatabaseFailure on exception', () async {
      when(mockDataSource.getTransactions(any, any))
          .thenThrow(const DatabaseException('Failed'));

      final result = await repository.getTransactions();

      expect(result.isLeft(), true);
      result.fold(
        (failure) => expect(failure, isA<DatabaseFailure>()),
        (_) => fail('Should have failed'),
      );
    });
  });

  group('saveTransaction', () {
    test('should return unit when save is successful', () async {
      when(mockDataSource.saveTransaction(any)).thenAnswer((_) async => {});

      final result = await repository.saveTransaction(tTransactionEntity);

      expect(result, const Right(unit));
      verify(mockDataSource.saveTransaction(tTransactionModel));
    });
  });
}
