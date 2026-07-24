import 'package:freezed_annotation/freezed_annotation.dart';
import 'analysis_trace.dart';
import 'feature_vector.dart';
import '../../entities/risk_analysis_entity.dart';

part 'analysis_session.freezed.dart';
part 'analysis_session.g.dart';

/// The immutable aggregate root representing a complete fraud analysis execution.
/// Serves as the single source of truth for the entire SentinelPay platform.
@freezed
class AnalysisSession with _$AnalysisSession {
  const factory AnalysisSession({
    required String id,
    required String transactionId,
    required String riskAnalysisId,
    required String engineVersion,
    required String rulesetVersion,
    required DateTime startedAt,
    required DateTime completedAt,
    required int executionTimeMs,
    required String riskLevel,
    required int riskScore,
    required double confidenceScore,
    String? userDecision,
    required FeatureVector featureVector,
    required RiskAnalysisEntity riskAnalysis,
    required List<AnalysisTrace> analysisTrace,
    required Map<String, double> confidenceBreakdown,
    required List<String> intelligenceSources,
    required Map<String, dynamic> metadata,
    required DateTime createdAt,
  }) = _AnalysisSession;

  factory AnalysisSession.fromJson(Map<String, dynamic> json) =>
      _$AnalysisSessionFromJson(json);
}
