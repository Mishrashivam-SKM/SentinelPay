import 'package:sqflite/sqflite.dart' as sql;
import 'package:path/path.dart';
import '../utils/logger.dart';
import 'database_engine.dart';

/// SQLite Implementation of DatabaseEngine.
/// Can be replaced with SQLCipherDatabaseEngine later without changing core code.
class SQLiteDatabaseEngine implements DatabaseEngine<sql.Database> {
  sql.Database? _database;

  @override
  Future<sql.Database> initDB(
    String filePath,
    int version,
    List<Migration> migrations,
  ) async {
    final dbPath = await sql.getDatabasesPath();
    final path = join(dbPath, filePath);

    AppLogger.i('Initializing SQLiteDatabaseEngine at: $path');

    _database = await sql.openDatabase(
      path,
      version: version,
      onCreate: (db, version) async {
        AppLogger.i('Creating SQLite Schema (v$version)');
        // Run all migrations sequentially on fresh create up to target version
        final sortedMigrations = List<Migration>.from(migrations)
          ..sort((a, b) => a.targetVersion.compareTo(b.targetVersion));

        for (final migration in sortedMigrations) {
          if (migration.targetVersion <= version) {
            AppLogger.d('Executing migration to v${migration.targetVersion}');
            await migration.execute(db);
          }
        }
      },
      onUpgrade: (db, oldVersion, newVersion) async {
        AppLogger.w('Upgrading Database from v$oldVersion to v$newVersion');
        
        final sortedMigrations = List<Migration>.from(migrations)
          ..sort((a, b) => a.targetVersion.compareTo(b.targetVersion));

        for (final migration in sortedMigrations) {
          if (migration.targetVersion > oldVersion && migration.targetVersion <= newVersion) {
            AppLogger.i('Executing migration for v${migration.targetVersion}');
            await migration.execute(db);
          }
        }
      },
    );

    return _database!;
  }

  @override
  Future<void> close() async {
    if (_database != null) {
      await _database!.close();
      _database = null;
      AppLogger.i('SQLiteDatabaseEngine connection closed');
    }
  }
}
