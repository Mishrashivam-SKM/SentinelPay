import 'package:sqflite/sqflite.dart' as sql;
import '../../config/database_config.dart';
import 'database_engine.dart';

/// Database Helper Singleton
/// Manages the database lifecycle using an injected DatabaseEngine.
class DatabaseHelper {
  final DatabaseEngine<sql.Database> _engine;
  sql.Database? _database;

  DatabaseHelper({required DatabaseEngine<sql.Database> engine}) : _engine = engine;

  Future<sql.Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('${DatabaseConfig.databaseName}.db');
    await seedDemoDataIfNeeded(_database!);
    return _database!;
  }

  Future<sql.Database> _initDB(String filePath) async {
    return await _engine.initDB(
      filePath,
      DatabaseConfig.databaseVersion,
      _migrations,
    );
  }

  /// Explicit version upgrade pipeline
  List<Migration> get _migrations => [
        // v1: Initial Schema Creation
        Migration(
          targetVersion: 1,
          execute: (db) async {
            final database = db as sql.Database;
            // Users Table
            await database.execute('''
              CREATE TABLE ${DatabaseConfig.usersTable} (
                id TEXT PRIMARY KEY,
                name TEXT NOT NULL,
                is_biometric_enabled INTEGER NOT NULL DEFAULT 0,
                has_completed_onboarding INTEGER NOT NULL DEFAULT 0,
                created_at INTEGER NOT NULL
              )
            ''');

            // Risk Analyses Table
            await database.execute('''
              CREATE TABLE ${DatabaseConfig.riskAnalysesTable} (
                id TEXT PRIMARY KEY,
                transaction_id TEXT NOT NULL,
                risk_score INTEGER NOT NULL,
                risk_level TEXT NOT NULL,
                engine_version TEXT NOT NULL,
                factors_json TEXT NOT NULL,
                created_at INTEGER NOT NULL
              )
            ''');

            // Transactions Table
            await database.execute('''
              CREATE TABLE ${DatabaseConfig.transactionsTable} (
                id TEXT PRIMARY KEY,
                upi_id TEXT NOT NULL,
                amount REAL NOT NULL,
                status TEXT NOT NULL,
                timestamp INTEGER NOT NULL,
                risk_analysis_id TEXT,
                is_reported INTEGER NOT NULL DEFAULT 0,
                FOREIGN KEY (risk_analysis_id) REFERENCES ${DatabaseConfig.riskAnalysesTable} (id)
              )
            ''');
          },
        ),
        Migration(
          targetVersion: 2,
          execute: (db) async {
            final database = db as sql.Database;
            await database.execute('ALTER TABLE ${DatabaseConfig.transactionsTable} ADD COLUMN payee_name TEXT');
            await database.execute('ALTER TABLE ${DatabaseConfig.transactionsTable} ADD COLUMN transaction_note TEXT');
            await database.execute('ALTER TABLE ${DatabaseConfig.transactionsTable} ADD COLUMN transaction_reference TEXT');
            await database.execute('ALTER TABLE ${DatabaseConfig.transactionsTable} ADD COLUMN merchant_category TEXT');
            await database.execute('ALTER TABLE ${DatabaseConfig.transactionsTable} ADD COLUMN currency TEXT NOT NULL DEFAULT "INR"');
          },
        ),
        Migration(
          targetVersion: 3,
          execute: (db) async {
            final database = db as sql.Database;
            await database.execute('''
              CREATE TABLE ${DatabaseConfig.analysisSessionsTable} (
                id TEXT PRIMARY KEY,
                transaction_id TEXT NOT NULL,
                risk_analysis_id TEXT NOT NULL,
                engine_version TEXT NOT NULL,
                ruleset_version TEXT NOT NULL,
                started_at INTEGER NOT NULL,
                completed_at INTEGER NOT NULL,
                execution_time_ms INTEGER NOT NULL,
                risk_level TEXT NOT NULL,
                risk_score INTEGER NOT NULL,
                confidence_score REAL NOT NULL,
                user_decision TEXT,
                feature_vector TEXT NOT NULL,
                analysis_trace TEXT NOT NULL,
                confidence_breakdown TEXT NOT NULL,
                intelligence_sources TEXT NOT NULL,
                metadata TEXT NOT NULL,
                created_at INTEGER NOT NULL
              )
            ''');
          },
        ),
      ];

  Future<void> close() async {
    await _engine.close();
    _database = null;
  }

  Future<void> seedDemoDataIfNeeded(sql.Database db) async {
    final countResult = await db.rawQuery('SELECT COUNT(*) as count FROM ${DatabaseConfig.analysisSessionsTable}');
    final count = (countResult.first['count'] as int?) ?? 0;
    if (count > 0) return;

    final batch = db.batch();
    for (int i = 0; i < 15; i++) {
      final isSafe = i % 3 != 0;
      final riskLevel = isSafe ? 'SAFE' : (i % 5 == 0 ? 'CRITICAL' : 'HIGH');
      final riskScore = isSafe ? 150 + (i * 10) : 800 + (i * 10);
      
      batch.insert(
        DatabaseConfig.analysisSessionsTable,
        {
          'id': 'session_demo_$i',
          'transaction_id': 'txn_demo_$i',
          'risk_analysis_id': 'risk_demo_$i',
          'engine_version': '1.0.0',
          'ruleset_version': '2026.07.A',
          'started_at': DateTime.now().subtract(Duration(days: i, hours: i)).millisecondsSinceEpoch,
          'completed_at': DateTime.now().subtract(Duration(days: i, hours: i)).add(const Duration(milliseconds: 145)).millisecondsSinceEpoch,
          'execution_time_ms': 145 + i,
          'risk_level': riskLevel,
          'risk_score': riskScore,
          'confidence_score': 0.95,
          'user_decision': null,
          'feature_vector': '{"deviceTrust": 0.9, "accountAgeDays": 365, "velocity1h": 1, "velocity24h": 2, "amountDeviation": 0.5, "timeOfDayAnomaly": 0.1, "locationDistance": 5.0}',
          'analysis_trace': '[{"phase": "Extraction", "durationMs": 40, "details": "Extracted signals"}, {"phase": "Evaluation", "durationMs": 100, "details": "Rules applied"}]',
          'confidence_breakdown': '{"Data Quality": 0.9, "Model Certainty": 0.95, "Historical Variance": 0.8}',
          'intelligence_sources': '["Device Metrics", "Behavioral ML", "Community Network"]',
          'metadata': '{"demo": true}',
          'created_at': DateTime.now().subtract(Duration(days: i, hours: i)).millisecondsSinceEpoch,
        },
      );
    }
    await batch.commit(noResult: true);
  }
}
