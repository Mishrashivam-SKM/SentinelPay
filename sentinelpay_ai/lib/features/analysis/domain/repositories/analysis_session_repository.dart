import 'package:fpdart/fpdart.dart';
import '../../../../core/errors/failures.dart';
import '../engine/models/analysis_session.dart';

abstract class AnalysisSessionRepository {
  Future<Either<Failure, AnalysisSession>> getSession(String id);
  Future<Either<Failure, Unit>> saveSession(AnalysisSession session);
  Future<Either<Failure, List<AnalysisSession>>> getAllSessions({int limit = 20, int offset = 0, String? riskLevel});
  Future<Either<Failure, List<AnalysisSession>>> searchSessions(String query);
}
