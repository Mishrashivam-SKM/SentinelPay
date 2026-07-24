import 'dart:convert';
import 'package:sqflite/sqflite.dart';
import '../../../../config/database_config.dart';
import '../../domain/engine/models/analysis_session.dart';
import '../../domain/entities/risk_analysis_entity.dart';
import '../../domain/engine/models/feature_vector.dart';
import '../../domain/engine/models/analysis_trace.dart';
import 'package:fpdart/fpdart.dart';
import '../../../../core/constants/risk_levels.dart';

abstract class AnalysisSessionLocalDataSource {
  Future<AnalysisSession> getSession(String id);
  Future<Unit> saveSession(AnalysisSession session);
  Future<List<AnalysisSession>> getAllSessions({int limit = 20, int offset = 0, String? riskLevel});
  Future<List<AnalysisSession>> searchSessions(String query);
}

extension AnalysisSessionSqlMapper on AnalysisSession {
  static AnalysisSession fromSqlMap(Map<String, dynamic> map, RiskAnalysisEntity riskAnalysis) {
    return AnalysisSession(
      id: map['id'] as String,
      transactionId: map['transaction_id'] as String,
      riskAnalysisId: map['risk_analysis_id'] as String,
      engineVersion: map['engine_version'] as String,
      rulesetVersion: map['ruleset_version'] as String,
      startedAt: DateTime.fromMillisecondsSinceEpoch(map['started_at'] as int),
      completedAt: DateTime.fromMillisecondsSinceEpoch(map['completed_at'] as int),
      executionTimeMs: map['execution_time_ms'] as int,
      riskLevel: map['risk_level'] as String,
      riskScore: map['risk_score'] as int,
      confidenceScore: map['confidence_score'] as double,
      userDecision: map['user_decision'] as String?,
      featureVector: FeatureVector.fromJson(jsonDecode(map['feature_vector'] as String) as Map<String, dynamic>),
      riskAnalysis: riskAnalysis,
      analysisTrace: (jsonDecode(map['analysis_trace'] as String) as List)
          .map((e) => AnalysisTrace.fromJson(e as Map<String, dynamic>))
          .toList(),
      confidenceBreakdown: Map<String, double>.from(jsonDecode(map['confidence_breakdown'] as String) as Map),
      intelligenceSources: List<String>.from(jsonDecode(map['intelligence_sources'] as String) as Iterable),
      metadata: jsonDecode(map['metadata'] as String) as Map<String, dynamic>,
      createdAt: DateTime.fromMillisecondsSinceEpoch(map['created_at'] as int),
    );
  }

  Map<String, dynamic> toSqlMap() {
    return {
      'id': id,
      'transaction_id': transactionId,
      'risk_analysis_id': riskAnalysisId,
      'engine_version': engineVersion,
      'ruleset_version': rulesetVersion,
      'started_at': startedAt.millisecondsSinceEpoch,
      'completed_at': completedAt.millisecondsSinceEpoch,
      'execution_time_ms': executionTimeMs,
      'risk_level': riskLevel,
      'risk_score': riskScore,
      'confidence_score': confidenceScore,
      'user_decision': userDecision,
      'feature_vector': jsonEncode(featureVector.toJson()),
      'analysis_trace': jsonEncode(analysisTrace.map((e) => e.toJson()).toList()),
      'confidence_breakdown': jsonEncode(confidenceBreakdown),
      'intelligence_sources': jsonEncode(intelligenceSources),
      'metadata': jsonEncode(metadata),
      'created_at': createdAt.millisecondsSinceEpoch,
    };
  }
}

class AnalysisSessionLocalDataSourceImpl implements AnalysisSessionLocalDataSource {
  final Database database;

  AnalysisSessionLocalDataSourceImpl({required this.database});

  @override
  Future<AnalysisSession> getSession(String id) async {
    try {
      final results = await database.query(
        DatabaseConfig.analysisSessionsTable,
        where: 'id = ?',
        whereArgs: [id],
      );
      if (results.isEmpty) {
        throw Exception('Session not found');
      }
      
      final map = results.first;
      
      final riskAnalysis = RiskAnalysisEntity(
        id: map['risk_analysis_id'] as String,
        transactionId: map['transaction_id'] as String,
        riskScore: map['risk_score'] as int,
        riskLevel: RiskLevel.values.firstWhere(
          (e) => e.toString().split('.').last.toUpperCase() == (map['risk_level'] as String).toUpperCase(), 
          orElse: () => RiskLevel.safe
        ),
        engineVersion: map['engine_version'] as String,
        factors: const [], 
        createdAt: DateTime.fromMillisecondsSinceEpoch(map['created_at'] as int),
      );

      return AnalysisSessionSqlMapper.fromSqlMap(map, riskAnalysis);
    } catch (e) {
      throw Exception('Failed to retrieve session: $e');
    }
  }

  @override
  Future<Unit> saveSession(AnalysisSession session) async {
    try {
      await database.insert(
        DatabaseConfig.analysisSessionsTable,
        session.toSqlMap(),
        conflictAlgorithm: ConflictAlgorithm.replace,
      );
      return unit;
    } catch (e) {
      throw Exception('Failed to save session: $e');
    }
  }

  @override
  Future<List<AnalysisSession>> getAllSessions({int limit = 20, int offset = 0, String? riskLevel}) async {
    try {
      final results = await database.query(
        DatabaseConfig.analysisSessionsTable,
        where: riskLevel != null ? 'risk_level = ?' : null,
        whereArgs: riskLevel != null ? [riskLevel] : null,
        orderBy: 'created_at DESC',
        limit: limit,
        offset: offset,
      );

      return results.map((map) {
        final riskAnalysis = RiskAnalysisEntity(
          id: map['risk_analysis_id'] as String,
          transactionId: map['transaction_id'] as String,
          riskScore: map['risk_score'] as int,
          riskLevel: RiskLevel.values.firstWhere(
            (e) => e.toString().split('.').last.toUpperCase() == (map['risk_level'] as String).toUpperCase(), 
            orElse: () => RiskLevel.safe
          ),
          engineVersion: map['engine_version'] as String,
          factors: const [],
          createdAt: DateTime.fromMillisecondsSinceEpoch(map['created_at'] as int),
        );
        return AnalysisSessionSqlMapper.fromSqlMap(map, riskAnalysis);
      }).toList();
    } catch (e) {
      throw Exception('Failed to get all sessions: $e');
    }
  }

  @override
  Future<List<AnalysisSession>> searchSessions(String query) async {
    try {
      final results = await database.query(
        DatabaseConfig.analysisSessionsTable,
        where: 'transaction_id LIKE ? OR risk_level LIKE ?',
        whereArgs: ['%$query%', '%$query%'],
        orderBy: 'created_at DESC',
        limit: 20,
      );

      return results.map((map) {
        final riskAnalysis = RiskAnalysisEntity(
          id: map['risk_analysis_id'] as String,
          transactionId: map['transaction_id'] as String,
          riskScore: map['risk_score'] as int,
          riskLevel: RiskLevel.values.firstWhere(
            (e) => e.toString().split('.').last.toUpperCase() == (map['risk_level'] as String).toUpperCase(), 
            orElse: () => RiskLevel.safe
          ),
          engineVersion: map['engine_version'] as String,
          factors: const [],
          createdAt: DateTime.fromMillisecondsSinceEpoch(map['created_at'] as int),
        );
        return AnalysisSessionSqlMapper.fromSqlMap(map, riskAnalysis);
      }).toList();
    } catch (e) {
      throw Exception('Failed to search sessions: $e');
    }
  }
}
