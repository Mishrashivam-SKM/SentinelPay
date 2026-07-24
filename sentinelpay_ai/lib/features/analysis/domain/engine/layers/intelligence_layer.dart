import 'package:sentinelpay_ai/features/history/domain/entities/transaction_entity.dart';
import '../models/feature_vector.dart';
import '../models/layer_result.dart';

/// Base interface for all Fraud Intelligence Layers.
/// Each layer independently analyzes the transaction and features
/// to contribute to the overall Risk Fusion.
abstract class IntelligenceLayer {
  /// The unique name of this layer for explainability and logging.
  String get layerName;

  /// Process the transaction and current feature vector to produce a score output and execution trace.
  Future<LayerResult> analyze({
    required TransactionEntity transaction,
    required FeatureVector featureVector,
  });
}
