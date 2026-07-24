import 'dart:math';
import 'package:sentinelpay_ai/features/history/domain/entities/transaction_entity.dart';
import 'package:sentinelpay_ai/features/history/domain/repositories/transaction_repository.dart';
import '../models/feature_vector.dart';
import '../models/analysis_trace.dart';

class FeatureExtractionResult {
  final FeatureVector vector;
  final AnalysisTrace trace;

  const FeatureExtractionResult(this.vector, this.trace);
}

/// Layer 1: Feature Extraction
/// Parses raw transaction data into a structured `FeatureVector`.
/// Incorporates historical transaction data to compute true statistical values.
class FeatureExtractionLayer {
  final TransactionRepository _transactionRepository;

  FeatureExtractionLayer(this._transactionRepository);

  Future<FeatureExtractionResult> extractFeatures(TransactionEntity transaction) async {
    final stopwatch = Stopwatch()..start();

    // Fetch history
    final historyResult = await _transactionRepository.getTransactions(limit: 100);
    List<TransactionEntity> history = [];
    if (historyResult.isRight()) {
       historyResult.match((l) => null, (r) => history = r);
    }
    
    // Filter to only approved transactions before this one (to avoid including itself if it's already saved somehow)
    final validHistory = history
        .where((t) => t.status == TransactionStatus.approved && t.timestamp.isBefore(transaction.timestamp))
        .toList();

    double? mean;
    double? variance;
    double? stdDev;
    double zScore = 0;
    double percentile = 0;
    final bool hasHistory = validHistory.length >= 5;

    if (hasHistory) {
       final amounts = validHistory.map((t) => t.amount).toList();
       amounts.sort();
       
       mean = amounts.reduce((a, b) => a + b) / amounts.length;
       
       variance = amounts.map((a) => pow(a - mean!, 2)).reduce((a, b) => a + b) / amounts.length;
       
       stdDev = sqrt(variance);
       
       if (stdDev > 0) {
         zScore = (transaction.amount - mean) / stdDev;
       } else {
         zScore = (transaction.amount == mean) ? 0.0 : (transaction.amount > mean ? 3.0 : -3.0);
       }
       
       final int lowerCount = amounts.where((a) => a <= transaction.amount).length;
       percentile = (lowerCount / amounts.length) * 100.0;
    }

    final oneHourAgo = transaction.timestamp.subtract(const Duration(hours: 1));
    final int velocity1h = validHistory.where((t) => t.timestamp.isAfter(oneHourAgo)).length;
    
    final twentyFourHoursAgo = transaction.timestamp.subtract(const Duration(hours: 24));
    final velocity24h = validHistory.where((t) => t.timestamp.isAfter(twentyFourHoursAgo)).length;

    final hour = transaction.timestamp.hour;
    final isUnusualTime = hour >= 1 && hour <= 5;
    
    const hasCommunityData = true; 
    
    // Mocking community reports for decay logic
    List<DateTime> reportDates = [];
    if (transaction.upiId.contains('suspicious')) {
       // 5 reports: 2 recent, 3 stale
       reportDates = [
         DateTime.now().subtract(const Duration(days: 1)),
         DateTime.now().subtract(const Duration(days: 3)),
         DateTime.now().subtract(const Duration(days: 30)),
         DateTime.now().subtract(const Duration(days: 60)),
         DateTime.now().subtract(const Duration(days: 90)),
       ];
    } else if (transaction.upiId.contains('stale_reports')) {
       // Only old reports
       reportDates = [
         DateTime.now().subtract(const Duration(days: 100)),
         DateTime.now().subtract(const Duration(days: 150)),
       ];
    }
    final flags = reportDates.length;
    
    final ageDays = transaction.upiId.contains('new') ? 2 : 365;

    final vector = FeatureVector(
      amountZScore: zScore,
      amountPercentile: percentile,
      velocity1Hour: velocity1h,
      velocity24Hours: velocity24h,
      isUnusualTimeOfDay: isUnusualTime,
      communityFlags: flags,
      communityReportDates: reportDates,
      beneficiaryAgeDays: ageDays,
      isNewDevice: false,
      deviceTrustScore: 0.95,
      hasSufficientHistory: hasHistory,
      hasCommunityData: hasCommunityData,
    );

    stopwatch.stop();

    final trace = AnalysisTrace(
      title: 'Feature Extraction',
      description: hasHistory 
          ? 'Extracted ${validHistory.length} historical signals. Computed statistics.' 
          : 'Insufficient history. Operating with degraded signals.',
      status: hasHistory ? TraceStatus.success : TraceStatus.warning,
      durationMs: stopwatch.elapsedMilliseconds,
      timestamp: DateTime.now(),
    );

    return FeatureExtractionResult(vector, trace);
  }
}
