/// Migration definition mapping to a target database version
class Migration {
  final int targetVersion;
  final Future<void> Function(dynamic db) execute;

  const Migration({
    required this.targetVersion,
    required this.execute,
  });
}

/// Abstract Database Engine allowing underlying storage technologies 
/// (e.g. SQLite, SQLCipher, Hive) to be swapped without affecting application code.
abstract class DatabaseEngine<T> {
  /// Initialize the database with a schema and migrations
  Future<T> initDB(String filePath, int version, List<Migration> migrations);

  /// Close the database connection
  Future<void> close();

  /// Abstract CRUD operations (Optional if the app relies directly on T in datasources, 
  /// but best practice for full abstraction).
  /// For this MVP, we return the raw database object T (e.g. sqflite.Database) 
  /// to the data sources, since Data Sources are allowed to depend on specific DB libraries.
}
