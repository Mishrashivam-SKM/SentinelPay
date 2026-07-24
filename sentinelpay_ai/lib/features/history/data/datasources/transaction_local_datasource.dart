import 'package:sqflite/sqflite.dart' as sql;
import '../../../../core/errors/exceptions.dart';
import '../../../../config/database_config.dart';
import '../models/transaction_model.dart';

abstract class TransactionLocalDataSource {
  Future<void> saveTransaction(TransactionModel transaction);
  Future<List<TransactionModel>> getTransactions(int limit, int offset);
  Future<TransactionModel?> getTransactionById(String id);
  Future<void> updateTransactionStatus(String id, String status);
}

class TransactionLocalDataSourceImpl implements TransactionLocalDataSource {
  final sql.Database database;

  TransactionLocalDataSourceImpl({required this.database});

  @override
  Future<void> saveTransaction(TransactionModel transaction) async {
    try {
      await database.insert(
        DatabaseConfig.transactionsTable,
        transaction.toJson(),
        conflictAlgorithm: sql.ConflictAlgorithm.replace,
      );
    } catch (e) {
      throw DatabaseException('Failed to save transaction', e.toString());
    }
  }

  @override
  Future<List<TransactionModel>> getTransactions(int limit, int offset) async {
    try {
      final results = await database.query(
        DatabaseConfig.transactionsTable,
        orderBy: 'timestamp DESC',
        limit: limit,
        offset: offset,
      );
      
      return results.map((json) => TransactionModel.fromJson(json)).toList();
    } catch (e) {
      throw DatabaseException('Failed to fetch transactions', e.toString());
    }
  }

  @override
  Future<TransactionModel?> getTransactionById(String id) async {
    try {
      final results = await database.query(
        DatabaseConfig.transactionsTable,
        where: 'id = ?',
        whereArgs: [id],
        limit: 1,
      );
      
      if (results.isEmpty) return null;
      return TransactionModel.fromJson(results.first);
    } catch (e) {
      throw DatabaseException('Failed to fetch transaction by id', e.toString());
    }
  }

  @override
  Future<void> updateTransactionStatus(String id, String status) async {
    try {
      await database.update(
        DatabaseConfig.transactionsTable,
        {'status': status},
        where: 'id = ?',
        whereArgs: [id],
      );
    } catch (e) {
      throw DatabaseException('Failed to update transaction status', e.toString());
    }
  }
}
