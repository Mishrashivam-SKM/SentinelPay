import 'package:flutter_test/flutter_test.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:sentinelpay_ai/config/database_config.dart';
import 'package:sentinelpay_ai/features/history/data/datasources/transaction_local_datasource.dart';
import 'package:sentinelpay_ai/features/history/data/models/transaction_model.dart';

void main() {
  late Database database;
  late TransactionLocalDataSourceImpl dataSource;

  setUpAll(() {
    // Initialize FFI for unit tests on desktop
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
  });

  setUp(() async {
    database = await databaseFactory.openDatabase(inMemoryDatabasePath);
    
    // Create the schema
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
    await database.execute('''
      CREATE TABLE ${DatabaseConfig.transactionsTable} (
        id TEXT PRIMARY KEY,
        upi_id TEXT NOT NULL,
        amount REAL NOT NULL,
        payee_name TEXT,
        transaction_note TEXT,
        transaction_reference TEXT,
        merchant_category TEXT,
        currency TEXT NOT NULL DEFAULT 'INR',
        status TEXT NOT NULL,
        timestamp INTEGER NOT NULL,
        risk_analysis_id TEXT,
        is_reported INTEGER NOT NULL DEFAULT 0,
        FOREIGN KEY (risk_analysis_id) REFERENCES ${DatabaseConfig.riskAnalysesTable} (id)
      )
    ''');

    dataSource = TransactionLocalDataSourceImpl(database: database);
  });

  tearDown(() async {
    await database.close();
  });

  const tTransactionModel = TransactionModel(
    id: 'txn-123',
    upiId: 'merchant@upi',
    amount: 1500.0,
    status: 'approved',
    timestamp: 1672531200000,
  );

  group('saveTransaction', () {
    test('should insert transaction into database', () async {
      // Act
      await dataSource.saveTransaction(tTransactionModel);

      // Assert
      final results = await database.query(DatabaseConfig.transactionsTable);
      expect(results.length, 1);
      expect(results.first['id'], 'txn-123');
    });
  });

  group('getTransactions', () {
    test('should return list of transactions ordered by timestamp desc', () async {
      // Arrange
      final t2 = tTransactionModel.copyWith(id: 'txn-456', timestamp: 1672531300000);
      await dataSource.saveTransaction(tTransactionModel); // older
      await dataSource.saveTransaction(t2); // newer

      // Act
      final result = await dataSource.getTransactions(10, 0);

      // Assert
      expect(result.length, 2);
      expect(result.first.id, 'txn-456'); // Newer should be first
      expect(result.last.id, 'txn-123');
    });
  });

  group('updateTransactionStatus', () {
    test('should update the status of existing transaction', () async {
      // Arrange
      await dataSource.saveTransaction(tTransactionModel);

      // Act
      await dataSource.updateTransactionStatus('txn-123', 'flagged');

      // Assert
      final result = await dataSource.getTransactionById('txn-123');
      expect(result?.status, 'flagged');
    });
  });
}
