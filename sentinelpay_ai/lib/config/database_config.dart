/// Database configuration constants
/// Per Database.md: SQLite + SQLCipher configuration
class DatabaseConfig {
  DatabaseConfig._();

  static const String databaseName = 'sentinelpay';
  static const int databaseVersion = 3;

  // Table names
  static const String usersTable = 'users';
  static const String transactionsTable = 'transactions';
  static const String riskAnalysesTable = 'risk_analyses';
  static const String analysisSessionsTable = 'analysis_sessions';
  static const String communityReportsQueueTable = 'community_reports_queue';
  static const String trustScoreCacheTable = 'trust_score_cache';
}
