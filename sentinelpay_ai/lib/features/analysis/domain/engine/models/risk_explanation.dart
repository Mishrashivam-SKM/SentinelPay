import 'package:freezed_annotation/freezed_annotation.dart';

part 'risk_explanation.freezed.dart';
part 'risk_explanation.g.dart';

/// The output of the Explainability Engine, mapping raw scores into user-friendly insights.
@freezed
class RiskExplanation with _$RiskExplanation {
  const factory RiskExplanation({
    /// A single sentence executive summary of the risk
    required String executiveSummary,
    
    /// The top three factors driving the analysis (human readable)
    @Default([]) List<String> topFactors,
    
    /// A paragraph explaining the reasoning behind the score in detail
    required String detailedReasoning,
    
    /// Suggested next steps for the user
    @Default([]) List<String> actionableRecommendations,
  }) = _RiskExplanation;

  factory RiskExplanation.fromJson(Map<String, dynamic> json) =>
      _$RiskExplanationFromJson(json);
}
