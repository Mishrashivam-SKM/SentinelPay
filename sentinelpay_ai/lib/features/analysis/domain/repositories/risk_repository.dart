import 'package:fpdart/fpdart.dart';
import '../../../../core/errors/failures.dart';
import '../entities/risk_analysis_entity.dart';

/// Repository interface for Risk Analysis data
abstract class RiskRepository {
  /// Save a new risk analysis result
  Future<Either<Failure, Unit>> saveAnalysis(RiskAnalysisEntity analysis);

  /// Get analysis by transaction ID
  Future<Either<Failure, RiskAnalysisEntity?>> getAnalysisByTransactionId(String transactionId);
}
