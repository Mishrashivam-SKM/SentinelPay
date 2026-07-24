import 'package:sqflite/sqflite.dart';
import '../../../../config/database_config.dart';
import '../../domain/entities/dashboard_summary_entity.dart';

abstract class DashboardLocalDataSource {
  Future<DashboardSummaryEntity> getDashboardSummary();
}

class DashboardLocalDataSourceImpl implements DashboardLocalDataSource {
  final Database database;

  DashboardLocalDataSourceImpl({required this.database});

  @override
  Future<DashboardSummaryEntity> getDashboardSummary() async {
    try {
      final safeCountResult = await database.rawQuery(
        'SELECT COUNT(*) as count FROM ${DatabaseConfig.analysisSessionsTable} WHERE risk_level = ?',
        ['SAFE'],
      );
      final safeCount = (safeCountResult.first['count'] as int?) ?? 0;

      final flaggedCountResult = await database.rawQuery(
        'SELECT COUNT(*) as count FROM ${DatabaseConfig.analysisSessionsTable} WHERE risk_level != ?',
        ['SAFE'],
      );
      final flaggedCount = (flaggedCountResult.first['count'] as int?) ?? 0;

      final recentAnalysesResult = await database.query(
        DatabaseConfig.analysisSessionsTable,
        columns: ['id'],
        orderBy: 'created_at DESC',
        limit: 5,
      );
      final recentAnalysisIds = recentAnalysesResult.map((e) => e['id'] as String).toList();

      return DashboardSummaryEntity(
        deviceTrustScore: null,
        safeTransactionsCount: safeCount,
        flaggedTransactionsCount: flaggedCount,
        communityAlertsCount: null,
        recentAnalysisIds: recentAnalysisIds,
      );
    } catch (e) {
      throw Exception('Failed to retrieve dashboard summary: $e');
    }
  }
}
