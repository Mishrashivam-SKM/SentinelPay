# SentinelPay AI — Production Fraud Intelligence Platform

Version: 3.0 (FINAL)  
Designed By: Principal ML Engineering Team  
Status: FROZEN  
Date: July 24, 2026

---

## Executive Summary

This document defines a **fintech-grade fraud intelligence architecture** designed to evolve from MVP to production scale, following industry best practices from Stripe, Visa, Mastercard, and Revolut.

**Architecture Philosophy**: Layered, modular, evolvable fraud intelligence system combining multiple detection methodologies.

**Not**: Simple rules OR simple ML model  
**Instead**: **Hybrid Intelligence Platform** with clear evolution path

---

## Architectural Principles

1. **Layered Defense** - Multiple independent detection layers
2. **Explainability First** - Every decision must be interpretable
3. **Offline-Capable** - Core detection works without network
4. **Zero Vendor Lock-in** - Swappable components
5. **Production Evolution** - MVP → Production pathway defined
6. **<300ms Latency** - Real-time risk assessment
7. **Zero-Cost MVP** - No mandatory paid services

---

## System Architecture Overview

```
┌─────────────────────────────────────────────────────────────┐
│                    FRAUD INTELLIGENCE PLATFORM               │
├─────────────────────────────────────────────────────────────┤
│                                                               │
│  ┌───────────────────────────────────────────────────────┐  │
│  │              RISK FUSION ENGINE                       │  │
│  │  (Combines signals from all layers)                   │  │
│  └───────────────────────────────────────────────────────┘  │
│                           ↑                                   │
│        ┌──────────────────┼──────────────────┐              │
│        │                  │                  │              │
│  ┌─────▼─────┐  ┌────────▼────────┐  ┌─────▼──────┐       │
│  │ Layer 1:  │  │   Layer 2:      │  │  Layer 3:  │       │
│  │ Feature   │  │  Statistical    │  │ Behavioral │       │
│  │ Rules     │  │  Risk Models    │  │ Analytics  │       │
│  │           │  │                 │  │            │       │
│  │ (MVP)     │  │  (MVP: Basic)   │  │ (Future)   │       │
│  └───────────┘  │  (Future: ML)   │  └────────────┘       │
│                 └─────────────────┘                         │
│                                                               │
│  ┌─────────────────────────────────────────────────────┐   │
│  │              INTELLIGENCE SOURCES                    │   │
│  ├──────────────┬───────────────┬──────────────────────┤   │
│  │ Device       │ Community     │  Transaction         │   │
│  │ Intelligence │ Intelligence  │  History             │   │
│  │ (MVP)        │ (MVP)         │  (MVP)               │   │
│  └──────────────┴───────────────┴──────────────────────┘   │
│                                                               │
│  ┌─────────────────────────────────────────────────────┐   │
│  │           EXPLAINABILITY ENGINE                      │   │
│  │  (Feature contributions + confidence + reasoning)    │   │
│  └─────────────────────────────────────────────────────┘   │
└─────────────────────────────────────────────────────────────┘
```

---

## Layer 1: Feature Engineering & Rule-Based Detection

### Purpose
Fast, deterministic first-pass detection for known fraud patterns.

### Components (MVP)

**1. Feature Extractor**
```dart
class FeatureVector {
  // Transaction features
  final double amount;
  final double amountZScore;        // Statistical outlier detection
  final double amountPercentile;    // Relative to user history
  
  // Temporal features
  final int hourOfDay;
  final int dayOfWeek;
  final int minutesSinceLastTx;
  
  // Merchant features
  final bool isNewMerchant;
  final int merchantAgeDays;
  final String merchantCategory;
  
  // Behavioral features
  final int txCountLast24h;
  final int txCountLastHour;
  final double avgTxAmount30d;
  
  // Device features
  final double deviceTrustScore;
  final bool developerModeEnabled;
  final String deviceModel;
  
  // Community features  
  final double communityTrustScore;
  final int reportCount;
  
  // Total: 15-20 engineered features
}
```

**2. Rule Engine**
```dart
class RuleBasedDetector {
  final List<FraudRule> rules = [
    // Velocity rules
    FraudRule(
      id: 'high_velocity',
      weight: 25,
      condition: (f) => f.txCountLastHour >= 3,
      reason: 'Multiple rapid transactions detected'
    ),
    
    // Amount rules
    FraudRule(
      id: 'statistical_outlier',
      weight: 30,
      condition: (f) => f.amountZScore > 3.0,
      reason: 'Amount is ${f.amountZScore}σ above your average'
    ),
    
    // Temporal rules
    FraudRule(
      id: 'unusual_hour',
      weight: 15,
      condition: (f) => f.hourOfDay >= 2 && f.hourOfDay < 5,
      reason: 'Transaction during unusual hours (2-5 AM)'
    ),
    
    // Merchant rules
    FraudRule(
      id: 'new_high_value',
      weight: 35,
      condition: (f) => f.isNewMerchant && f.amount > 10000,
      reason: 'Large payment to new merchant'
    ),
    
    // Community rules
    FraudRule(
      id: 'community_flagged',
      weight: 40,
      condition: (f) => f.communityTrustScore < 30,
      reason: '${f.reportCount} users reported this merchant'
    ),
  ];
}
```

**Why Rules in MVP**:
- ✅ Zero-cost, instant deployment
- ✅ Fully explainable
- ✅ Works offline
- ✅ Captures known fraud patterns
- ✅ Fast (<30ms)
- ✅ Easy to update

---

## Layer 2: Statistical Risk Models

### MVP: Z-Score & Percentile Analysis

**Statistical Anomaly Detection**:
```dart
class StatisticalRiskModel {
  Future<RiskSignal> analyze(FeatureVector features) async {
    final userHistory = await _getUserTransactionHistory();
    
    // Calculate statistical measures
    final amountStats = _calculateStats(userHistory.amounts);
    final timeStats = _calculateStats(userHistory.hourOfDay);
    
    // Z-score detection
    final amountZScore = (features.amount - amountStats.mean) / amountStats.std;
    final isAmountAnomaly = amountZScore.abs() > 2.5;
    
    // Percentile detection  
    final amountPercentile = _percentileRank(features.amount, userHistory.amounts);
    final isTopPercentile = amountPercentile > 0.95;
    
    // Time-of-day anomaly
    final hourZScore = (features.hourOfDay - timeStats.mean) / timeStats.std;
    final isTimeAnomaly = hourZScore.abs() > 2.0;
    
    return RiskSignal(
      score: _aggregateAnomalyScore([
        isAmountAnomaly ? 30 : 0,
        isTopPercentile ? 20 : 0,
        isTimeAnomaly ? 15 : 0,
      ]),
      confidence: _calculateConfidence(userHistory.length),
      features: {
        'amount_zscore': amountZScore,
        'amount_percentile': amountPercentile,
        'time_anomaly': isTimeAnomaly,
      }
    );
  }
}
```

### Future: Machine Learning Models

**Phase 2: Gradient Boosted Trees (LightGBM)**
- Train on real fraud data collected post-launch
- Offline inference via TensorFlow Lite
- SHAP values for explainability
- A/B test against rules

**Phase 3: Neural Networks**
- Deep learning for complex patterns
- Transaction sequence modeling (LSTM)
- Graph neural networks for merchant networks

**Why Not MVP**:
- ⚠️ No labeled training data yet
- ⚠️ Need real fraud patterns
- ⚠️ Rules + statistics sufficient for launch
- ✅ Architecture ready for ML drop-in replacement

---

## Layer 3: Behavioral Analytics

### Future Implementation

**User Behavior Profiling**:
```dart
class BehavioralAnalytics {
  // Analyze spending patterns
  - Typical transaction amounts
  - Typical transaction times
  - Typical merchant categories
  - Typical payment frequency
  
  // Detect deviations
  - Sudden change in spending patterns
  - New merchant category
  - Geographic inconsistencies
  - Device changes
}
```

**Why Not MVP**:
- ⚠️ Requires historical user data (cold start problem)
- ⚠️ Complex to build in 5 hours
- ✅ Foundation in place (transaction history)
- ✅ Can add in Phase 2

---

## Intelligence Sources

### 1. Device Intelligence (MVP)

```dart
class DeviceIntelligence {
  Future<DeviceProfile> analyze() async {
    return DeviceProfile(
      deviceId: await _getDeviceId(),
      model: await _getDeviceModel(),
      osVersion: await _getOSVersion(),
      appVersion: await _getAppVersion(),
      firstSeen: await _getInstallDate(),
      
      // Security signals
      developerModeEnabled: await _isDeveloperMode(),
      biometricAvailable: await _isBiometricAvailable(),
      screenLockEnabled: await _isScreenLockEnabled(),
      
      // Trust score (0-100)
      trustScore: await _calculateDeviceTrust(),
    );
  }
  
  double _calculateDeviceTrust() {
    int score = 100;
    
    if (developerModeEnabled) score -= 20;
    if (!biometricAvailable) score -= 10;
    if (!screenLockEnabled) score -= 15;
    if (_isRooted()) score -= 30;
    
    return score.clamp(0, 100).toDouble();
  }
}
```

### 2. Community Intelligence (MVP)

```dart
class CommunityIntelligence {
  Future<CommunityProfile> analyze(String identifier) async {
    final reports = await _getCommunityReports(identifier);
    
    return CommunityProfile(
      identifier: identifier,
      reportCount: reports.length,
      trustScore: _calculateTrustScore(reports),
      categories: _aggregateCategories(reports),
      firstReportDate: reports.firstOrNull?.date,
      lastReportDate: reports.lastOrNull?.date,
    );
  }
  
  double _calculateTrustScore(List<Report> reports) {
    if (reports.isEmpty) return 100.0;
    
    // Decay function: older reports matter less
    final weightedReports = reports.map((r) {
      final daysSinceReport = DateTime.now().difference(r.date).inDays;
      final decayFactor = math.exp(-daysSinceReport / 90);  // 90-day half-life
      return decayFactor;
    }).fold(0.0, (sum, weight) => sum + weight);
    
    // Trust score inversely proportional to weighted reports
    return (100 - (weightedReports * 8)).clamp(0, 100);
  }
}
```

### 3. Transaction History Analytics (MVP)

```dart
class TransactionHistoryAnalytics {
  Future<HistoricalProfile> analyze(String userId) async {
    final history = await _getTransactionHistory(userId);
    
    return HistoricalProfile(
      transactionCount: history.length,
      avgAmount: _mean(history.map((t) => t.amount)),
      stdAmount: _stdDev(history.map((t) => t.amount)),
      avgHour: _mean(history.map((t) => t.timestamp.hour)),
      commonMerchants: _mostFrequent(history.map((t) => t.merchant)),
      avgTimeBetweenTx: _avgGap(history.map((t) => t.timestamp)),
    );
  }
}
```

---

## Risk Fusion Engine

### Purpose
Combine signals from all layers into final risk score with explainable reasoning.

```dart
class RiskFusionEngine {
  Future<FraudAssessment> assess(Transaction transaction) async {
    // Extract features
    final features = await featureExtractor.extract(transaction);
    
    // Parallel execution of all layers
    final signals = await Future.wait([
      ruleEngine.evaluate(features),          // Layer 1
      statisticalModel.analyze(features),     // Layer 2
      // behavioralAnalyzer.analyze(features), // Layer 3 (future)
    ]);
    
    // Weighted fusion
    final ruleScore = signals[0].score;
    final statScore = signals[1].score;
    
    final fusedScore = (ruleScore * 0.6) + (statScore * 0.4);
    
    // Confidence calculation
    final confidence = _calculateConfidence(signals);
    
    // Generate explanation
    final explanation = explanationEngine.generate(
      score: fusedScore,
      signals: signals,
      features: features,
    );
    
    return FraudAssessment(
      riskScore: fusedScore,
      riskLevel: _mapToRiskLevel(fusedScore),
      confidence: confidence,
      explanation: explanation,
      inferenceTime: stopwatch.elapsedMilliseconds,
      modelVersions: {
        'rules': ruleEngine.version,
        'statistical': statisticalModel.version,
      },
    );
  }
}
```

---

## Explainability Engine

### Multi-Level Explanation System

```dart
class ExplanationEngine {
  Explanation generate({
    required double score,
    required List<RiskSignal> signals,
    required FeatureVector features,
  }) {
    // Extract top contributing factors
    final contributors = _rankContributions(signals);
    
    // Generate three levels of explanation
    return Explanation(
      // Level 1: One-sentence summary
      summary: _generateSummary(score),
      
      // Level 2: Top 3 factors (user-facing)
      primaryFactors: contributors.take(3).map((c) => 
        _translateToUserLanguage(c, features)
      ).toList(),
      
      // Level 3: Detailed breakdown (for advanced users)
      detailedAnalysis: {
        'rule_contributions': _extractRuleContributions(signals[0]),
        'statistical_anomalies': _extractAnomalies(signals[1]),
        'feature_values': features.toMap(),
        'confidence_breakdown': _explainConfidence(signals),
      },
      
      // Confidence indicator
      confidence: _calculateOverallConfidence(signals),
      confidenceReason: _explainConfidence(signals),
    );
  }
  
  String _translateToUserLanguage(Contribution c, FeatureVector f) {
    switch (c.type) {
      case 'amount_outlier':
        return '⚠️ Amount (₹${f.amount}) is ${f.amountZScore.toStringAsFixed(1)}× your typical spending';
      
      case 'community_flagged':
        return '⚠️ ${f.reportCount} users reported this merchant as suspicious';
      
      case 'new_merchant':
        return '⚠️ First-time payment to this merchant';
      
      case 'unusual_time':
        return '⚠️ Transaction at ${f.hourOfDay}:00 is unusual for you';
      
      case 'high_velocity':
        return '⚠️ ${f.txCountLastHour} payments in the last hour';
      
      default:
        return c.reason;
    }
  }
}
```


---

## Confidence Scoring

### Multi-Dimensional Confidence

```dart
class ConfidenceCalculator {
  double calculate(List<RiskSignal> signals, FeatureVector features) {
    // Factor 1: Data availability (0-1)
    final dataAvailability = _assessDataQuality(features);
    
    // Factor 2: Signal agreement (0-1)
    final signalAgreement = _assessSignalConsistency(signals);
    
    // Factor 3: Historical accuracy (0-1)
    final historicalAccuracy = _getModelAccuracy();
    
    // Factor 4: Feature completeness (0-1)
    final featureCompleteness = _assessFeatureCompleteness(features);
    
    // Weighted combination
    return (
      dataAvailability * 0.3 +
      signalAgreement * 0.3 +
      historicalAccuracy * 0.2 +
      featureCompleteness * 0.2
    );
  }
  
  double _assessSignalConsistency(List<RiskSignal> signals) {
    // If all signals agree (all high or all low), confidence is higher
    final scores = signals.map((s) => s.score).toList();
    final variance = _variance(scores);
    
    // Low variance = high agreement = high confidence
    return 1.0 / (1.0 + variance / 1000);
  }
}
```

---

## Evolution Pathway

### MVP (Demo Day) → Phase 2 (Launch) → Phase 3 (Scale)

```
MVP (Week 1)
├── Feature Engineering ✅
├── Rule-Based Detection ✅
├── Statistical Models (Z-score) ✅
├── Device Intelligence ✅
├── Community Intelligence ✅
├── Risk Fusion ✅
└── Explainability ✅

Phase 2 (Month 1-2)
├── Supervised ML (LightGBM)
│   ├── Train on real fraud data
│   └── A/B test against rules
├── Behavioral Analytics
│   ├── User spending profiles
│   └── Deviation detection
├── Enhanced Device Intelligence
│   ├── Biometric consistency
│   └── Location patterns
└── Model Retraining Pipeline

Phase 3 (Month 3-6)
├── Deep Learning Models
│   ├── Transaction sequences (LSTM)
│   └── Merchant embeddings
├── Graph-Based Detection
│   ├── Merchant networks
│   └── Fraud rings
├── Unsupervised Anomaly Detection
│   ├── Isolation Forest
│   └── Autoencoder
├── Real-time Feature Store
└── Ensemble Stacking

Phase 4 (Month 6-12)
├── Federated Learning
├── Real-time Model Updates
├── Cross-device Behavior
├── Biometric Behavioral Analytics
└── Advanced Graph Analytics
```

---

## Component Selection Matrix

| Component | MVP | Phase 2 | Phase 3 | Rationale |
|-----------|-----|---------|---------|-----------|
| **Feature Engineering** | ✅ Full | Enhance | Enhance | Foundation for all models |
| **Rule Engine** | ✅ Full | Keep | Keep | Fast, explainable, baseline |
| **Statistical Models** | ✅ Basic | Enhanced | Advanced | Z-score sufficient for MVP |
| **Supervised ML** | ❌ | ✅ LightGBM | ✅ Neural Net | Need labeled data first |
| **Unsupervised ML** | ❌ | ⚠️ Pilot | ✅ Full | Requires historical patterns |
| **Behavioral Analytics** | ⚠️ Basic | ✅ Full | ✅ Full | Cold start problem |
| **Graph Analytics** | ❌ | ❌ | ✅ Full | Requires network data |
| **Device Intelligence** | ✅ Basic | ✅ Enhanced | ✅ Advanced | Easy to implement |
| **Community Intelligence** | ✅ Full | ✅ Full | ✅ Full | Key differentiator |
| **Risk Fusion** | ✅ Weighted | ✅ Ensemble | ✅ Stacking | Core orchestration |
| **Explainability** | ✅ Full | ✅ Enhanced | ✅ SHAP | Trust requirement |
| **Confidence Scoring** | ✅ Full | ✅ Enhanced | ✅ Calibrated | Decision support |

---

## Performance Targets

### MVP
- **Inference Time**: <300ms total
  - Feature extraction: <50ms
  - Rule evaluation: <30ms
  - Statistical analysis: <50ms
  - Risk fusion: <20ms
  - Explanation generation: <50ms
- **Accuracy**: ~80% (acceptable for MVP)
- **False Positive Rate**: <10%
- **Explainability**: 100% of decisions

### Phase 2 (with ML)
- **Inference Time**: <200ms
- **Accuracy**: ~92%
- **False Positive Rate**: <5%
- **Model Size**: <10MB

### Phase 3 (Production)
- **Inference Time**: <150ms
- **Accuracy**: >95%
- **False Positive Rate**: <3%
- **Fraud Detection Rate**: >90%

---

## Offline vs Online Components

### Offline-Capable (MVP)
- ✅ Feature extraction
- ✅ Rule evaluation
- ✅ Statistical models (using cached stats)
- ✅ Device intelligence
- ✅ Risk fusion
- ✅ Explanation generation

### Requires Network (MVP)
- ⚠️ Community intelligence (with cache fallback)
- ⚠️ Trust score updates

### Future Online Components
- Real-time model updates
- Global fraud pattern database
- Merchant network analysis
- Cross-user behavioral patterns

---

## Cost Analysis

### MVP (Zero-Cost)
- Feature engineering: Local computation
- Rule engine: Local computation
- Statistical models: Local computation
- Device intelligence: Local APIs
- Community intelligence: Supabase Free (500MB)
- Total: **₹0/month**

### Phase 2 (Low-Cost)
- ML model training: Local Python or Colab Free
- Model serving: On-device TFLite
- Enhanced community data: Supabase Pro (₹2,000/month)
- Total: **₹2,000/month** for 10K users

### Phase 3 (Production Scale)
- ML infrastructure: Self-hosted or AWS (₹20,000/month)
- Feature store: Redis cluster (₹5,000/month)
- Monitoring: DataDog (₹10,000/month)
- Total: **₹35,000/month** for 100K users

---

## Abstraction Layer Design

### Core Interfaces

```dart
// Fraud detector interface (swappable implementations)
abstract class FraudDetector {
  Future<RiskSignal> detect(FeatureVector features);
  String get version;
  String get type;
}

// Implementations
class RuleBasedDetector implements FraudDetector { }
class StatisticalDetector implements FraudDetector { }
class MLDetector implements FraudDetector { }  // Future

// Intelligence source interface
abstract class IntelligenceSource {
  Future<IntelligenceSignal> gather(Context context);
  String get sourceName;
}

// Implementations
class DeviceIntelligence implements IntelligenceSource { }
class CommunityIntelligence implements IntelligenceSource { }
class TransactionIntelligence implements IntelligenceSource { }

// Fusion strategy interface
abstract class FusionStrategy {
  double fuse(List<RiskSignal> signals);
  String get strategyName;
}

// Implementations
class WeightedAverageFusion implements FusionStrategy { }
class EnsembleVotingFusion implements FusionStrategy { }  // Future
class StackingFusion implements FusionStrategy { }  // Future
```

**Benefits**:
- ✅ Swap ML models without changing app
- ✅ A/B test different detectors
- ✅ Add new intelligence sources easily
- ✅ Evolve fusion strategies
- ✅ No vendor lock-in

---

## Testing Strategy

### MVP Testing

**Unit Tests**:
- Each fraud rule independently
- Feature extraction accuracy
- Statistical calculations
- Risk fusion logic
- Confidence scoring

**Integration Tests**:
- End-to-end fraud detection pipeline
- Performance benchmarks (<300ms)
- Offline mode functionality

**Synthetic Data Testing**:
- Generate 1000 synthetic transactions
- 700 normal, 200 suspicious, 100 fraud
- Validate detection rates

### Future Testing (with Real Data)

**A/B Testing**:
- Rule engine vs ML model
- Different fusion strategies
- Feature importance

**Shadow Mode**:
- Run new models alongside production
- Compare results without impacting users

**Backtesting**:
- Test models on historical fraud cases
- Measure precision/recall

---

## Model Retraining Pipeline (Future)

```
User Feedback
    ↓
Label Collection (fraud/not fraud)
    ↓
Feature Engineering
    ↓
Model Training (weekly/monthly)
    ↓
Validation & A/B Testing
    ↓
Model Deployment (via app update or remote config)
    ↓
Monitoring & Evaluation
    ↓
(repeat)
```

---

## Why This Architecture is Superior

### vs Pure Rule-Based
- ✅ Statistical models catch unknown patterns
- ✅ Scalable to ML without rewrite
- ✅ Multiple layers of defense

### vs Pure ML
- ✅ Explainable decisions (trust)
- ✅ Works with zero training data (MVP)
- ✅ Faster inference (rules are fast)
- ✅ Offline capable

### vs LLM Wrapper
- ✅ Zero API costs
- ✅ <300ms latency (not 2-5 seconds)
- ✅ Deterministic explainability
- ✅ Privacy-preserving (local)
- ✅ Production-grade (not experimental)

### Hybrid Advantage
- ✅ **Best of all worlds**
- ✅ Evolvable architecture
- ✅ Multiple intelligence sources
- ✅ Layered defense
- ✅ Production-proven approach (Stripe uses similar)

---

## Demo Day Narrative

**Judge**: "How does your AI work?"

**You**: "We use a layered fraud intelligence platform combining multiple detection methodologies:

1. **Feature Engineering**: We extract 15-20 contextual signals from every transaction
2. **Rule-Based Detection**: Fast pattern matching for known fraud indicators
3. **Statistical Risk Models**: Z-score anomaly detection based on your spending history
4. **Device Intelligence**: Trust scoring based on device security posture
5. **Community Intelligence**: Crowdsourced fraud reports from our user base
6. **Risk Fusion Engine**: Combines all signals into a confident assessment

Every decision is fully explainable with quantified confidence."

**Judge**: "That's production-grade! What's the inference time?"

**You**: "Under 300ms for the complete analysis, fully on-device, works offline."

**Judge**: "Impressive! How will this evolve?"

**You**: "Phase 2 adds supervised ML models trained on real fraud data. Phase 3 adds behavioral analytics and graph-based detection. The architecture is designed to scale from MVP to enterprise."

**Impact**: 🏆 **Extremely Impressive** - Shows depth of thought and production orientation

---

## Final Architecture Decision

**APPROVED: Hybrid Layered Fraud Intelligence Platform**

### MVP Components (Demo Day)
1. ✅ Feature Engineering (15-20 features)
2. ✅ Rule-Based Detection (6-8 rules)
3. ✅ Statistical Risk Models (Z-score, percentiles)
4. ✅ Device Intelligence (trust scoring)
5. ✅ Community Intelligence (crowdsourced reports)
6. ✅ Risk Fusion Engine (weighted combination)
7. ✅ Multi-Level Explainability
8. ✅ Confidence Scoring

### Evolution Path (Post-MVP)
- Phase 2: Add supervised ML (LightGBM)
- Phase 3: Add behavioral analytics
- Phase 4: Add graph-based detection

### Timeline Impact
- MVP implementation: **+15 minutes** vs pure rules
- More code but better architecture
- Production-ready from day one

---

**Status**: ✅ **FINAL ARCHITECTURE - APPROVED FOR IMPLEMENTATION**

**Next**: Update Architecture.md and ExecutiveSummary.md with this design
