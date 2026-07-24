# AI & Fraud Detection Architecture

Version: 1.0  
Status: FROZEN  
Date: July 24, 2026

---

## Overview

**MVP Approach**: Rule-based fraud detection with ML-ready architecture

**Rationale**:
- No labeled training data available
- Rules are explainable by design
- Zero-cost implementation
- Fast to build for demo
- Architecture supports ML model swap post-demo

---

## Feature Extraction

### Core Features (MVP)

| Feature | Type | Calculation | Range |
|---------|------|-------------|-------|
| amount_normalized | Float | amount / user_avg_amount | 0.0 - 10.0+ |
| time_of_day | Int | hour (0-23) | 0 - 23 |
| day_of_week | Int | weekday (0-6) | 0 - 6 |
| is_new_merchant | Bool | first-time payment | 0 or 1 |
| community_trust_score | Float | from API/cache | 0 - 100 |
| payment_velocity | Int | count in last 60 min | 0 - 10+ |

### Feature Extractor Implementation

```dart
class FeatureExtractor {
  final TransactionRepository repository;
  final CommunityRepository communityRepository;

  Future<FeatureVector> extract(Transaction transaction) async {
    // 1. Amount normalization
    final history = await repository.getTransactionHistory();
    final avgAmount = _calculateAverage(history.map((t) => t.amount));
    final amountNormalized = avgAmount > 0 
        ? transaction.amount / avgAmount 
        : 1.0;

    // 2. Time features
    final timeOfDay = transaction.timestamp.hour;
    final dayOfWeek = transaction.timestamp.weekday - 1; // 0-6

    // 3. Merchant recency
    final isNewMerchant = !history.any((t) => 
        t.merchantName == transaction.merchantName
    );

    // 4. Community trust score (with cache)
    final trustScore = await communityRepository.getTrustScore(
      transaction.upiId,
      cacheFirst: true, // Use cache, fallback to API
    );

    // 5. Payment velocity
    final recentTransactions = history.where((t) =>
        DateTime.now().difference(t.timestamp).inMinutes <= 60
    ).length;

    return FeatureVector(
      amountNormalized: amountNormalized,
      timeOfDay: timeOfDay,
      dayOfWeek: dayOfWeek,
      isNewMerchant: isNewMerchant,
      communityTrustScore: trustScore ?? 100.0,
      paymentVelocity: recentTransactions,
    );
  }

  double _calculateAverage(Iterable<double> values) {
    if (values.isEmpty) return 0.0;
    return values.reduce((a, b) => a + b) / values.length;
  }
}
```

---

## Rule-Based Fraud Engine

### Rule Definitions

```dart
class FraudRule {
  final String id;
  final String description;
  final int riskPoints;
  final bool Function(FeatureVector) condition;

  const FraudRule({
    required this.id,
    required this.description,
    required this.riskPoints,
    required this.condition,
  });
}

class FraudDetectionEngine {
  final List<FraudRule> rules = [
    // Rule 1: Large amount
    FraudRule(
      id: 'large_amount',
      description: 'Amount is significantly higher than usual',
      riskPoints: 30,
      condition: (features) => features.amountNormalized > 5.0,
    ),
    
    // Rule 2: Unusual time
    FraudRule(
      id: 'unusual_time',
      description: 'Transaction during unusual hours',
      riskPoints: 10,
      condition: (features) => 
          features.timeOfDay >= 2 && features.timeOfDay < 5,
    ),
    
    // Rule 3: New merchant
    FraudRule(
      id: 'new_merchant',
      description: 'First-time payment to this merchant',
      riskPoints: 15,
      condition: (features) => features.isNewMerchant,
    ),
    
    // Rule 4: Low community trust
    FraudRule(
      id: 'low_community_trust',
      description: 'Merchant has low community trust score',
      riskPoints: 25,
      condition: (features) => features.communityTrustScore < 30,
    ),
    
    // Rule 5: High velocity
    FraudRule(
      id: 'high_velocity',
      description: 'Multiple payments in short time',
      riskPoints: 20,
      condition: (features) => features.paymentVelocity > 3,
    ),
    
    // Rule 6: Round number (common in scams)
    FraudRule(
      id: 'round_amount',
      description: 'Amount is a round number',
      riskPoints: 5,
      condition: (features) {
        final amount = features.originalTransaction.amount;
        return amount % 10000 == 0 || amount % 50000 == 0;
      },
    ),
  ];

  Future<RiskScore> calculateRiskScore(FeatureVector features) async {
    int totalRisk = 0;
    final triggeredRules = <FraudRule>[];

    for (final rule in rules) {
      if (rule.condition(features)) {
        totalRisk += rule.riskPoints;
        triggeredRules.add(rule);
      }
    }

    // Normalize to 0-100
    final normalizedScore = (totalRisk / 100.0 * 100).clamp(0, 100).toDouble();

    return RiskScore(
      score: normalizedScore,
      triggeredRules: triggeredRules,
      features: features,
    );
  }
}
```

---

## Risk Level Mapping

```dart
enum RiskLevel {
  safe,      // 0-20
  low,       // 20-40
  medium,    // 40-70
  high,      // 70-90
  critical,  // 90-100
}

extension RiskLevelMapping on double {
  RiskLevel toRiskLevel() {
    if (this < 20) return RiskLevel.safe;
    if (this < 40) return RiskLevel.low;
    if (this < 70) return RiskLevel.medium;
    if (this < 90) return RiskLevel.high;
    return RiskLevel.critical;
  }
}
```

---

## Explanation Engine

### Template-Based Explanations

```dart
class ExplanationEngine {
  static const Map<String, String> templates = {
    'large_amount': 'This amount (₹{amount}) is {multiplier}x your usual payments',
    'unusual_time': 'Payments at {time} are uncommon',
    'new_merchant': 'This is your first payment to this merchant',
    'low_community_trust': '{count} users reported this merchant as suspicious',
    'high_velocity': "You've made {count} payments in the last hour",
    'round_amount': 'Scammers often request round numbers like ₹{amount}',
  };

  Explanation generate(RiskScore riskScore) {
    final topRules = riskScore.triggeredRules
        .take(3) // Show top 3 factors
        .toList();

    final factors = topRules.map((rule) {
      final template = templates[rule.id] ?? rule.description;
      return _interpolate(template, riskScore.features);
    }).toList();

    final summary = _generateSummary(riskScore);

    return Explanation(
      summary: summary,
      factors: factors,
      riskLevel: riskScore.score.toRiskLevel(),
      confidence: _calculateConfidence(riskScore),
    );
  }

  String _generateSummary(RiskScore riskScore) {
    final level = riskScore.score.toRiskLevel();
    
    switch (level) {
      case RiskLevel.safe:
        return "This payment looks safe based on your history";
      case RiskLevel.low:
        return "This payment has minor unusual patterns";
      case RiskLevel.medium:
        return "This payment shows some concerning patterns";
      case RiskLevel.high:
        return "This payment has multiple suspicious indicators";
      case RiskLevel.critical:
        return "This payment shows strong scam indicators";
    }
  }

  String _interpolate(String template, FeatureVector features) {
    return template
        .replaceAll('{amount}', _formatCurrency(features.originalTransaction.amount))
        .replaceAll('{multiplier}', features.amountNormalized.toStringAsFixed(1))
        .replaceAll('{time}', _formatTime(features.timeOfDay))
        .replaceAll('{count}', features.paymentVelocity.toString());
  }

  double _calculateConfidence(RiskScore riskScore) {
    // Confidence based on number of triggered rules and data availability
    final ruleCount = riskScore.triggeredRules.length;
    final hasCommunityData = riskScore.features.communityTrustScore != 100.0;
    
    if (ruleCount >= 3 && hasCommunityData) return 0.9;
    if (ruleCount >= 2) return 0.75;
    if (ruleCount >= 1) return 0.6;
    return 0.5;
  }
}
```

---

## Complete Analysis Pipeline

```dart
class AnalyzeTransactionUseCase {
  final FeatureExtractor featureExtractor;
  final FraudDetectionEngine fraudEngine;
  final ExplanationEngine explanationEngine;

  Future<RiskAnalysis> execute(Transaction transaction) async {
    // 1. Extract features
    final features = await featureExtractor.extract(transaction);

    // 2. Calculate risk score
    final riskScore = await fraudEngine.calculateRiskScore(features);

    // 3. Generate explanation
    final explanation = explanationEngine.generate(riskScore);

    return RiskAnalysis(
      transaction: transaction,
      riskScore: riskScore.score,
      riskLevel: riskScore.score.toRiskLevel(),
      explanation: explanation,
      timestamp: DateTime.now(),
    );
  }
}
```

---

## Future ML Integration Path

### Phase 2: LightGBM Model

```dart
// ML Engine Interface (for future)
abstract class MLEngine {
  Future<double> predict(FeatureVector features);
  Future<Map<String, double>> getFeatureImportance();
}

// LightGBM Implementation (future)
class LightGBMEngine implements MLEngine {
  late Interpreter interpreter;

  Future<void> loadModel(String modelPath) async {
    interpreter = await Interpreter.fromAsset(modelPath);
  }

  @override
  Future<double> predict(FeatureVector features) async {
    final input = features.toTensorInput();
    final output = List.filled(1, 0.0).reshape([1, 1]);
    
    interpreter.run(input, output);
    
    return output[0][0] * 100; // Normalize to 0-100
  }

  @override
  Future<Map<String, double>> getFeatureImportance() async {
    // SHAP-style feature importance (simplified)
    return {
      'amount_normalized': 0.35,
      'community_trust_score': 0.25,
      'is_new_merchant': 0.15,
      'payment_velocity': 0.15,
      'time_of_day': 0.10,
    };
  }
}

// Swappable engine
class AdaptiveFraudEngine {
  final MLEngine? mlEngine;
  final FraudDetectionEngine ruleEngine;

  Future<RiskScore> calculateRiskScore(FeatureVector features) async {
    if (mlEngine != null) {
      // Use ML model if available
      final score = await mlEngine!.predict(features);
      final importance = await mlEngine!.getFeatureImportance();
      return RiskScore.fromML(score, importance);
    } else {
      // Fallback to rules
      return await ruleEngine.calculateRiskScore(features);
    }
  }
}
```

---

## Performance Optimization

### Caching Strategy

```dart
class CachedCommunityRepository implements CommunityRepository {
  final CommunityRepository remote;
  final Map<String, CachedTrustScore> _cache = {};
  final Duration cacheDuration = Duration(hours: 1);

  @override
  Future<double?> getTrustScore(String identifier, {bool cacheFirst = true}) async {
    // Check cache first
    if (cacheFirst && _cache.containsKey(identifier)) {
      final cached = _cache[identifier]!;
      if (DateTime.now().difference(cached.timestamp) < cacheDuration) {
        return cached.score;
      }
    }

    // Fetch from API with timeout
    try {
      final score = await remote.getTrustScore(identifier)
          .timeout(Duration(milliseconds: 500));
      
      _cache[identifier] = CachedTrustScore(score, DateTime.now());
      return score;
    } catch (e) {
      // Return cached value even if expired, or default
      return _cache[identifier]?.score ?? 100.0;
    }
  }
}
```

### Performance Target

- **Feature Extraction**: <50ms
- **Rule Evaluation**: <50ms
- **Explanation Generation**: <50ms
- **Community API Call**: <500ms (with cache fallback)
- **Total Analysis Time**: <300ms

---

## Testing Strategy

```dart
void main() {
  group('FraudDetectionEngine', () {
    late FraudDetectionEngine engine;

    setUp(() {
      engine = FraudDetectionEngine();
    });

    test('high amount triggers large_amount rule', () async {
      final features = FeatureVector(
        amountNormalized: 10.0,
        timeOfDay: 14,
        dayOfWeek: 2,
        isNewMerchant: false,
        communityTrustScore: 80.0,
        paymentVelocity: 0,
      );

      final result = await engine.calculateRiskScore(features);

      expect(result.score, greaterThanOrEqualTo(30));
      expect(result.triggeredRules.any((r) => r.id == 'large_amount'), isTrue);
    });

    test('multiple triggers compound risk score', () async {
      final features = FeatureVector(
        amountNormalized: 8.0,      // +30
        timeOfDay: 3,               // +10
        isNewMerchant: true,        // +15
        communityTrustScore: 20.0,  // +25
        paymentVelocity: 5,         // +20
      );

      final result = await engine.calculateRiskScore(features);

      expect(result.score, greaterThan(80)); // Critical risk
      expect(result.triggeredRules.length, equals(5));
    });
  });
}
```

---

## Conclusion

This AI architecture provides:

- ✅ Zero-cost implementation (rule-based)
- ✅ Explainable by design (no black box)
- ✅ Fast inference (<300ms)
- ✅ Offline-capable
- ✅ ML-ready (swappable engine)
- ✅ Testable and maintainable

**Status**: ✅ FROZEN
