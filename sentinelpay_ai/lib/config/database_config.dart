import '../core/constants/app_constants.dart';

/// Database configuration constants
/// Per Database.md: SQLite + SQLCipher configuration
class DatabaseConfig {
  DatabaseConfig._();

  static const String databaseName = AppConstants.databaseName;
  static const int databaseVersion = AppConstants.databaseVersion;

  // Table names
  static const String usersTable = 'users';
  static const String transactionsTable = 'transactions';
  static const String riskAnalysesTable = 'risk_analyses';
  static const String communityReportsQueueTable = 'community_reports_queue';
  static const String trustScoreCacheTable = 'trust_score_cache';
}
