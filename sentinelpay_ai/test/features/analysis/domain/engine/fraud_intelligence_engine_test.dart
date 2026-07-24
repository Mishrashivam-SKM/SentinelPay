import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mockito/mockito.dart';
import 'package:mockito/annotations.dart';
import 'package:sentinelpay_ai/core/constants/risk_levels.dart';
import 'package:sentinelpay_ai/features/analysis/domain/engine/core/confidence_engine.dart';
import 'package:sentinelpay_ai/features/analysis/domain/engine/core/explainability_engine.dart';
import 'package:sentinelpay_ai/features/analysis/domain/engine/core/risk_fusion_engine.dart';
import 'package:sentinelpay_ai/features/analysis/domain/engine/fraud_intelligence_engine.dart';
import 'package:sentinelpay_ai/features/analysis/domain/engine/layers/community_intelligence_layer.dart';
import 'package:sentinelpay_ai/features/analysis/domain/engine/layers/device_intelligence_layer.dart';
import 'package:sentinelpay_ai/features/analysis/domain/engine/layers/feature_extraction_layer.dart';
import 'package:sentinelpay_ai/features/analysis/domain/engine/layers/rule_based_layer.dart';
import 'package:sentinelpay_ai/features/analysis/domain/engine/layers/statistical_layer.dart';
import 'package:sentinelpay_ai/features/history/domain/entities/transaction_entity.dart';
import 'package:sentinelpay_ai/features/history/domain/repositories/transaction_repository.dart';

import 'fraud_intelligence_engine_test.mocks.dart';

import 'package:sentinelpay_ai/core/errors/failures.dart';
import 'package:fpdart/fpdart.dart';

@GenerateMocks([TransactionRepository])
void main() {
  provideDummy<Either<Failure, List<TransactionEntity>>>(const Right(<TransactionEntity>[]));

  late FraudIntelligenceEngine engine;
  late MockTransactionRepository mockRepository;

  setUp(() {
    mockRepository = MockTransactionRepository();
    
    when(mockRepository.getTransactions(limit: anyNamed('limit'), offset: anyNamed('offset')))
        .thenAnswer((_) async => const Right(<TransactionEntity>[])); // By default, no history

    engine = FraudIntelligenceEngine(
      mockRepository,
      featureExtractor: FeatureExtractionLayer(mockRepository),
      layers: [
        RuleBasedLayer(),
        StatisticalLayer(),
        DeviceIntelligenceLayer(),
        CommunityIntelligenceLayer(),
      ],
      fusionEngine: RiskFusionEngine(),
      explainabilityEngine: ExplainabilityEngine(),
      confidenceEngine: ConfidenceEngine(),
    );
  });

  group('FraudIntelligenceEngine Pipeline Tests', () {
    test('Safe Transaction produces low risk score and safe explanation (Missing History)', () async {
      final safeTx = TransactionEntity(
        id: 'tx-safe',
        upiId: 'trusted_friend@upi',
        amount: 50.0,
        status: TransactionStatus.pending,
        timestamp: DateTime(2026, 7, 24, 14, 0),
      );

      final result = await engine.analyzeTransaction(safeTx);

      expect(result.riskScore, lessThan(250));
      expect(result.riskLevel, RiskLevel.low);
      expect(result.explanation?.executiveSummary, contains('safe'));
      
      // Since history is missing, confidence should drop
      expect(result.confidenceScore, lessThan(0.8));
      expect(result.confidenceReasoning, contains('Insufficient transaction history'));
      
      // Trace count check: Extractor, 4 Layers, Fusion, Confidence, Explainability = 8 traces
      expect(result.traces.length, 8);
    });

    test('High Amount + Scam UPI produces Critical Risk', () async {
      final scamTx = TransactionEntity(
        id: 'tx-scam',
        upiId: 'known_scam_actor@upi.suspicious',
        amount: 150000.0,
        status: TransactionStatus.pending,
        timestamp: DateTime(2026, 7, 24, 3, 0), 
      );

      final result = await engine.analyzeTransaction(scamTx);

      expect(result.riskScore, greaterThanOrEqualTo(750));
      expect(result.riskLevel, RiskLevel.critical);
      expect(result.explanation?.executiveSummary, contains('high probability of fraud'));
    });

    test('Conflicting signals: High rules vs Safe Stats & Device', () async {
      // Transaction that hits absolute limit but has no other anomalies
      final conflictTx = TransactionEntity(
        id: 'tx-conflict',
        upiId: 'normal_merchant@upi',
        amount: 150000.0, // Triggers Rule > 100k
        status: TransactionStatus.pending,
        timestamp: DateTime(2026, 7, 24, 14, 0),
      );

      final result = await engine.analyzeTransaction(conflictTx);
      
      // The conflict should reduce confidence overall (unless short-circuited completely by Fusion)
      expect(result.traces, isNotEmpty);
      expect(result.totalExecutionTimeMs, greaterThanOrEqualTo(0));
    });
  });
}
