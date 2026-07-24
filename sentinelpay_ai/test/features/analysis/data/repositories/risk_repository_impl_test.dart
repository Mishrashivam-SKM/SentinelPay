import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:fpdart/fpdart.dart';
import 'package:sentinelpay_ai/core/errors/exceptions.dart';
import 'package:sentinelpay_ai/core/errors/failures.dart';
import 'package:sentinelpay_ai/features/analysis/data/datasources/risk_local_datasource.dart';
import 'package:sentinelpay_ai/features/analysis/data/models/risk_analysis_model.dart';
import 'package:sentinelpay_ai/features/analysis/data/repositories/risk_repository_impl.dart';

@GenerateMocks([RiskLocalDataSource])
import 'risk_repository_impl_test.mocks.dart';

void main() {
  late RiskRepositoryImpl repository;
  late MockRiskLocalDataSource mockDataSource;

  setUp(() {
    mockDataSource = MockRiskLocalDataSource();
    repository = RiskRepositoryImpl(localDataSource: mockDataSource);
  });

  const tRiskAnalysisModel = RiskAnalysisModel(
    id: 'risk-123',
    transactionId: 'txn-123',
    riskScore: 800,
    riskLevelStr: 'high',
    engineVersion: '1.0.0',
    factorsJson: '[]',
    explanationJson: null,
    createdAt: 1672531200000,
  );
  
  final tRiskAnalysisEntity = tRiskAnalysisModel.toEntity();

  group('getAnalysisByTransactionId', () {
    test('should return entity when successful', () async {
      when(mockDataSource.getAnalysisByTransactionId(any))
          .thenAnswer((_) async => tRiskAnalysisModel);

      final result = await repository.getAnalysisByTransactionId('txn-123');

      expect(result, Right(tRiskAnalysisEntity));
      verify(mockDataSource.getAnalysisByTransactionId('txn-123'));
    });

    test('should return DatabaseFailure on exception', () async {
      when(mockDataSource.getAnalysisByTransactionId(any))
          .thenThrow(const DatabaseException('Failed'));

      final result = await repository.getAnalysisByTransactionId('txn-123');

      expect(result.isLeft(), true);
      result.fold(
        (failure) => expect(failure, isA<DatabaseFailure>()),
        (_) => fail('Should have failed'),
      );
    });
  });
}
