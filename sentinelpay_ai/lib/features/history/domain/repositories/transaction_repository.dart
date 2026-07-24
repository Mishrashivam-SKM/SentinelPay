import 'package:fpdart/fpdart.dart';
import '../../../../core/errors/failures.dart';
import '../entities/transaction_entity.dart';

/// Repository interface for Transaction data
abstract class TransactionRepository {
  /// Save a new transaction or update an existing one
  Future<Either<Failure, Unit>> saveTransaction(TransactionEntity transaction);

  /// Get all transactions ordered by timestamp descending
  Future<Either<Failure, List<TransactionEntity>>> getTransactions({int limit = 50, int offset = 0});

  /// Get a specific transaction by ID
  Future<Either<Failure, TransactionEntity?>> getTransactionById(String id);
  
  /// Update the status of an existing transaction
  Future<Either<Failure, Unit>> updateTransactionStatus(String id, TransactionStatus status);
}
