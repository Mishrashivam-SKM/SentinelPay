import 'package:fpdart/fpdart.dart';
import '../../../../core/errors/exceptions.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/utils/logger.dart';
import '../../domain/entities/transaction_entity.dart';
import '../../domain/repositories/transaction_repository.dart';
import '../datasources/transaction_local_datasource.dart';
import '../models/transaction_model.dart';

class TransactionRepositoryImpl implements TransactionRepository {
  final TransactionLocalDataSource localDataSource;

  TransactionRepositoryImpl({required this.localDataSource});

  @override
  Future<Either<Failure, Unit>> saveTransaction(TransactionEntity transaction) async {
    try {
      final model = TransactionModel.fromEntity(transaction);
      await localDataSource.saveTransaction(model);
      return const Right(unit);
    } on DatabaseException catch (e) {
      AppLogger.e('DatabaseException in saveTransaction: ${e.message}', e);
      return Left(DatabaseFailure(e.message, e.debugMessage));
    } catch (e) {
      AppLogger.e('Unknown error in saveTransaction', e);
      return Left(DatabaseFailure('Unknown database error', e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<TransactionEntity>>> getTransactions({
    int limit = 50,
    int offset = 0,
  }) async {
    try {
      final models = await localDataSource.getTransactions(limit, offset);
      final entities = models.map((m) => m.toEntity()).toList();
      return Right(entities);
    } on DatabaseException catch (e) {
      AppLogger.e('DatabaseException in getTransactions: ${e.message}', e);
      return Left(DatabaseFailure(e.message, e.debugMessage));
    } catch (e) {
      AppLogger.e('Unknown error in getTransactions', e);
      return Left(DatabaseFailure('Unknown database error', e.toString()));
    }
  }

  @override
  Future<Either<Failure, TransactionEntity?>> getTransactionById(String id) async {
    try {
      final model = await localDataSource.getTransactionById(id);
      return Right(model?.toEntity());
    } on DatabaseException catch (e) {
      AppLogger.e('DatabaseException in getTransactionById: ${e.message}', e);
      return Left(DatabaseFailure(e.message, e.debugMessage));
    } catch (e) {
      AppLogger.e('Unknown error in getTransactionById', e);
      return Left(DatabaseFailure('Unknown database error', e.toString()));
    }
  }

  @override
  Future<Either<Failure, Unit>> updateTransactionStatus(String id, TransactionStatus status) async {
    try {
      await localDataSource.updateTransactionStatus(id, status.name);
      return const Right(unit);
    } on DatabaseException catch (e) {
      AppLogger.e('DatabaseException in updateTransactionStatus: ${e.message}', e);
      return Left(DatabaseFailure(e.message, e.debugMessage));
    } catch (e) {
      AppLogger.e('Unknown error in updateTransactionStatus', e);
      return Left(DatabaseFailure('Unknown database error', e.toString()));
    }
  }
}
