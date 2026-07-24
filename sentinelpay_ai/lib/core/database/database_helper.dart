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
      ];

  Future<void> close() async {
    await _engine.close();
    _database = null;
  }
}
