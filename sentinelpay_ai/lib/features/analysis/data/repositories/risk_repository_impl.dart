import 'package:fpdart/fpdart.dart';
import '../../../../core/errors/exceptions.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/utils/logger.dart';
import '../../domain/entities/risk_analysis_entity.dart';
import '../../domain/repositories/risk_repository.dart';
import '../datasources/risk_local_datasource.dart';
import '../models/risk_analysis_model.dart';

class RiskRepositoryImpl implements RiskRepository {
  final RiskLocalDataSource localDataSource;

  RiskRepositoryImpl({required this.localDataSource});

  @override
  Future<Either<Failure, Unit>> saveAnalysis(RiskAnalysisEntity analysis) async {
    try {
      final model = RiskAnalysisModel.fromEntity(analysis);
      await localDataSource.saveAnalysis(model);
      return const Right(unit);
    } on DatabaseException catch (e) {
      AppLogger.e('DatabaseException in saveAnalysis: ${e.message}', e);
      return Left(DatabaseFailure(e.message, e.debugMessage));
    } catch (e) {
      AppLogger.e('Unknown error in saveAnalysis', e);
      return Left(DatabaseFailure('Unknown database error', e.toString()));
    }
  }

  @override
  Future<Either<Failure, RiskAnalysisEntity?>> getAnalysisByTransactionId(String transactionId) async {
    try {
      final model = await localDataSource.getAnalysisByTransactionId(transactionId);
      return Right(model?.toEntity());
    } on DatabaseException catch (e) {
      AppLogger.e('DatabaseException in getAnalysisByTransactionId: ${e.message}', e);
      return Left(DatabaseFailure(e.message, e.debugMessage));
    } catch (e) {
      AppLogger.e('Unknown error in getAnalysisByTransactionId', e);
      return Left(DatabaseFailure('Unknown database error', e.toString()));
    }
  }
}
