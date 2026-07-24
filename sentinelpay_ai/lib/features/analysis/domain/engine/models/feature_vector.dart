import 'package:freezed_annotation/freezed_annotation.dart';

part 'feature_vector.freezed.dart';
part 'feature_vector.g.dart';

/// Extracted signals used by the Fraud Intelligence Engine.
@freezed
class FeatureVector with _$FeatureVector {
  const factory FeatureVector({
    /// Standardized Z-score of the transaction amount compared to user history. Null if insufficient history.
    double? amountZScore,
    
    /// Percentile of this transaction amount against user history. Null if insufficient history.
    double? amountPercentile,
    
    /// Number of transactions within the last 60 minutes
    @Default(0) int velocity1Hour,
    
    /// Number of transactions within the last 24 hours
    @Default(0) int velocity24Hours,
    
    /// True if the transaction occurs between 1 AM and 5 AM local time
    @Default(false) bool isUnusualTimeOfDay,
    
    /// Community reported complaints against this VPA/Merchant
    @Default(0) int communityFlags,
    
    /// How old the beneficiary account/VPA is (in days)
    @Default(365) int beneficiaryAgeDays,
    
    /// Whether this is a new device or IP address
    @Default(false) bool isNewDevice,
    
    /// Trust score of the current device environment (0.0 to 1.0)
    @Default(1.0) double deviceTrustScore,

    /// Whether there was sufficient historical data to compute rolling averages
    @Default(false) bool hasSufficientHistory,

    /// Whether community intelligence data was successfully retrieved
    @Default(false) bool hasCommunityData,

    /// Timestamps of community reports for this beneficiary to calculate time-decay
    @Default([]) List<DateTime> communityReportDates,
  }) = _FeatureVector;

  factory FeatureVector.fromJson(Map<String, dynamic> json) => _$FeatureVectorFromJson(json);
}
