import 'package:freezed_annotation/freezed_annotation.dart';

part 'dashboard_summary_entity.freezed.dart';

@freezed
class DashboardSummaryEntity with _$DashboardSummaryEntity {
  const factory DashboardSummaryEntity({
    double? deviceTrustScore,
    required int safeTransactionsCount,
    required int flaggedTransactionsCount,
    int? communityAlertsCount,
    required List<String> recentAnalysisIds,
  }) = _DashboardSummaryEntity;
}
