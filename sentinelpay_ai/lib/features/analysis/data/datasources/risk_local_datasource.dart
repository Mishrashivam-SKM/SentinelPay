import 'package:sqflite/sqflite.dart' as sql;
import '../../../../core/errors/exceptions.dart';
import '../../../../config/database_config.dart';
import '../models/risk_analysis_model.dart';

abstract class RiskLocalDataSource {
  Future<void> saveAnalysis(RiskAnalysisModel analysis);
  Future<RiskAnalysisModel?> getAnalysisByTransactionId(String transactionId);
}

class RiskLocalDataSourceImpl implements RiskLocalDataSource {
  final sql.Database database;

  RiskLocalDataSourceImpl({required this.database});

  @override
  Future<void> saveAnalysis(RiskAnalysisModel analysis) async {
    try {
      await database.insert(
        DatabaseConfig.riskAnalysesTable,
        analysis.toJson(),
        conflictAlgorithm: sql.ConflictAlgorithm.replace,
      );
    } catch (e) {
      throw DatabaseException('Failed to save risk analysis', e.toString());
    }
  }

  @override
  Future<RiskAnalysisModel?> getAnalysisByTransactionId(String transactionId) async {
    try {
      final results = await database.query(
        DatabaseConfig.riskAnalysesTable,
        where: 'transaction_id = ?',
        whereArgs: [transactionId],
        limit: 1,
      );
      
      if (results.isEmpty) return null;
      return RiskAnalysisModel.fromJson(results.first);
    } catch (e) {
      throw DatabaseException('Failed to fetch risk analysis', e.toString());
    }
  }
}
