import 'package:fpdart/fpdart.dart';
import '../../../../core/errors/exceptions.dart';
import '../../../../core/errors/failures.dart';
import '../../domain/engine/models/analysis_session.dart';
import '../../domain/repositories/analysis_session_repository.dart';
import '../datasources/analysis_session_local_datasource.dart';


class AnalysisSessionRepositoryImpl implements AnalysisSessionRepository {
  final AnalysisSessionLocalDataSource localDataSource;

  AnalysisSessionRepositoryImpl({required this.localDataSource});

  @override
  Future<Either<Failure, AnalysisSession>> getSession(String id) async {
    try {
      final session = await localDataSource.getSession(id);
      return Right(session);
    } on CacheException catch (e) {
      return Left(DatabaseFailure(e.message));
    } catch (e) {
      return Left(DatabaseFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Unit>> saveSession(AnalysisSession session) async {
    try {
      await localDataSource.saveSession(session);
      return const Right(unit);
    } catch (e) {
      return Left(DatabaseFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<AnalysisSession>>> getAllSessions({int limit = 20, int offset = 0, String? riskLevel}) async {
    try {
      final sessions = await localDataSource.getAllSessions(limit: limit, offset: offset, riskLevel: riskLevel);
      return Right(sessions);
    } catch (e) {
      return Left(DatabaseFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<AnalysisSession>>> searchSessions(String query) async {
    try {
      final sessions = await localDataSource.searchSessions(query);
      return Right(sessions);
    } catch (e) {
      return Left(DatabaseFailure(e.toString()));
    }
  }
}
