# Required Architecture Updates — Principal Engineering Review

Date: July 24, 2026  
Status: MANDATORY CHANGES

---

## Summary

Principal Engineering Review identified **8 critical** and **12 high-priority** issues requiring architectural changes before implementation.

**Timeline Impact**: +45 minutes (5h 35min total)

---

## CRITICAL ADDITIONS (Mandatory)

### 1. FraudDetector Abstraction Layer

**Add to**: `lib/core/fraud_detection/`

```dart
// Abstract interface for fraud detection
abstract class FraudDetector {
  Future<RiskScore> analyze(FeatureVector features);
  String get version;
  String get type; // 'rules', 'ml', 'hybrid'
}

// Rule-based implementation (MVP)
class RuleBasedFraudDetector implements FraudDetector {
  @override
  String get version => '1.0.0';
  
  @override
  String get type => 'rules';
  
  @override
  Future<RiskScore> analyze(FeatureVector features) async {
    // Existing rule logic
  }
}

// ML implementation (future)
class MLFraudDetector implements FraudDetector {
  final ModelRunner model;
  
  @override
  String get version => '2.0.0';
  
  @override
  String get type => 'ml';
  
  @override
  Future<RiskScore> analyze(FeatureVector features) async {
    // ML model inference
  }
}

// Hybrid implementation (future)
class HybridFraudDetector implements FraudDetector {
  final RuleBasedFraudDetector rules;
  final MLFraudDetector? ml;
  
  @override
  Future<RiskScore> analyze(FeatureVector features) async {
    if (ml != null) {
      return await ml!.analyze(features);
    }
    return await rules.analyze(features);
  }
}
```

**Milestone**: M4 (Fraud Engine)  
**Time Added**: +5 minutes

---

### 2. Backend Rate Limiting

**Add to**: `backend/app/middleware/rate_limit.py`

```python
from collections import defaultdict
from datetime import datetime, timedelta
from fastapi import HTTPException

class RateLimiter:
    def __init__(self):
        self.requests = defaultdict(list)
        self.violations = defaultdict(int)
    
    def check_rate_limit(self, device_id: str, limit: int, window: int):
        now = datetime.utcnow()
        cutoff = now - timedelta(seconds=window)
        
        # Clean old requests
        self.requests[device_id] = [
            req_time for req_time in self.requests[device_id]
            if req_time > cutoff
        ]
        
        # Check limit
        if len(self.requests[device_id]) >= limit:
            self.violations[device_id] += 1
            
            # Progressive penalties
            if self.violations[device_id] > 3:
                raise HTTPException(status_code=429, detail="Rate limit exceeded. Account temporarily suspended.")
            
            raise HTTPException(status_code=429, detail="Rate limit exceeded. Please try again later.")
        
        self.requests[device_id].append(now)

# Global rate limiter
rate_limiter = RateLimiter()

# Apply to endpoints
@app.post("/api/v1/community/report")
async def submit_report(device_id: str = Depends(verify_token)):
    rate_limiter.check_rate_limit(device_id, limit=10, window=60)  # 10/min
    rate_limiter.check_rate_limit(device_id, limit=100, window=3600)  # 100/hour
    rate_limiter.check_rate_limit(device_id, limit=1000, window=86400)  # 1000/day
    # ... rest of logic
```

**Milestone**: M9 (Community)  
**Time Added**: +10 minutes

---

### 3. Data Retention Policy

**Add to**: `lib/core/database/migrations.dart`

```dart
// Migration to add retention
Future<void> addDataRetentionPolicy(Database db) async {
  // Add archived column
  await db.execute('''
    ALTER TABLE transactions ADD COLUMN archived INTEGER DEFAULT 0
  ''');
  
  await db.execute('''
    ALTER TABLE transactions ADD COLUMN archived_at INTEGER
  ''');
  
  // Cleanup trigger
  await db.execute('''
    CREATE TRIGGER IF NOT EXISTS cleanup_old_transactions
    AFTER INSERT ON transactions
    BEGIN
      UPDATE transactions
      SET archived = 1, archived_at = strftime('%s', 'now')
      WHERE timestamp < strftime('%s', 'now', '-90 days')
        AND archived = 0;
    END
  ''');
}

// Manual cleanup service
class DataRetentionService {
  final Database db;
  
  Future<void> cleanupOldData() async {
    // Delete archived transactions older than 180 days
    await db.delete(
      'transactions',
      where: 'archived = 1 AND archived_at < ?',
      whereArgs: [DateTime.now().subtract(Duration(days: 180)).millisecondsSinceEpoch ~/ 1000],
    );
  }
  
  Future<int> getStorageUsage() async {
    final result = await db.rawQuery('SELECT page_count * page_size as size FROM pragma_page_count(), pragma_page_size()');
    return result.first['size'] as int;
  }
}
```

**Milestone**: M2 (Database)  
**Time Added**: +5 minutes

---

### 4. Structured Logging Framework

**Add to**: `lib/core/logging/logger.dart`

```dart
class AppLogger {
  static const _logFile = 'sentinelpay.log';
  
  static void logEvent(
    String event,
    {Map<String, dynamic>? properties,
    LogLevel level = LogLevel.info}
  ) {
    final log = {
      'timestamp': DateTime.now().toIso8601String(),
      'event': event,
      'level': level.name,
      'properties': _sanitize(properties ?? {}),
    };
    
    // Write to local file (no network)
    _writeToFile(jsonEncode(log));
    
    // Console in debug mode
    if (kDebugMode) {
      print('[${level.name.toUpperCase()}] $event: $properties');
    }
  }
  
  static Map<String, dynamic> _sanitize(Map<String, dynamic> data) {
    final sensitive = ['pin', 'token', 'password', 'upi_id', 'amount', 'device_id'];
    return data.map((key, value) {
      if (sensitive.any((s) => key.toLowerCase().contains(s))) {
        return MapEntry(key, '***REDACTED***');
      }
      return MapEntry(key, value);
    });
  }
}

enum LogLevel { debug, info, warning, error, critical }

// Usage
AppLogger.logEvent('risk_analysis_complete', properties: {
  'risk_score': riskScore.score,
  'risk_level': riskScore.level.name,
  'duration_ms': duration,
  'triggered_rules': riskScore.triggeredRules.map((r) => r.id).toList(),
});
```

**Milestone**: M1 (Foundation)  
**Time Added**: +3 minutes

---

### 5. Remote Configuration

**Add to**: `backend/app/routers/config.py`

```python
@app.get("/api/v1/config")
async def get_remote_config():
    return {
        "fraud_detection_enabled": True,
        "community_reports_enabled": True,
        "fraud_detector_version": "rules_v1",
        "risk_thresholds": {
            "high_risk": 70,
            "critical_risk": 90,
        },
        "force_update": False,
        "min_app_version": "1.0.0",
        "emergency_message": None,
        "feature_flags": {
            "show_feedback": True,
            "enable_ml_detector": False,
        },
        "cache_duration_hours": 1,
    }
```

**Add to**: `lib/core/config/remote_config.dart`

```dart
class RemoteConfig {
  bool fraudDetectionEnabled = true;
  bool communityReportsEnabled = true;
  String fraudDetectorVersion = 'rules_v1';
  Map<String, int> riskThresholds = {'high_risk': 70, 'critical_risk': 90};
  bool forceUpdate = false;
  String minAppVersion = '1.0.0';
  String? emergencyMessage;
  Map<String, bool> featureFlags = {};
  
  Future<void> fetch() async {
    try {
      final response = await dio.get('/api/v1/config');
      _parseConfig(response.data);
      await _saveToCache(response.data);
    } catch (e) {
      // Load from cache if network fails
      await _loadFromCache();
    }
  }
}
```

**Milestone**: M9 (Community)  
**Time Added**: +10 minutes

---

### 6. Community Report Validation

**Add to**: `backend/app/services/report_validator.py`

```python
class ReportValidator:
    async def validate(self, report: CommunityReport, device_id: str, db: Session) -> bool:
        checks = [
            await self._check_report_frequency(device_id, db),
            await self._check_duplicate_report(report, device_id, db),
            await self._check_identifier_format(report.identifier),
            await self._check_description_quality(report.description),
        ]
        
        return all(checks)
    
    async def _check_report_frequency(self, device_id: str, db: Session) -> bool:
        # Max 10 reports per day per device
        today_start = datetime.utcnow().replace(hour=0, minute=0, second=0)
        count = db.query(CommunityReport).filter(
            CommunityReport.device_id == device_id,
            CommunityReport.created_at >= today_start
        ).count()
        return count < 10
    
    async def _check_duplicate_report(self, report: CommunityReport, device_id: str, db: Session) -> bool:
        # No duplicate reports from same device for same identifier
        exists = db.query(CommunityReport).filter(
            CommunityReport.device_id == device_id,
            CommunityReport.identifier == report.identifier
        ).first()
        return exists is None
```

**Milestone**: M9 (Community)  
**Time Added**: +5 minutes

---

### 7. Data Export + Deletion (GDPR)

**Add to**: `lib/features/settings/data_management.dart`

```dart
class DataManagementService {
  Future<File> exportAllData() async {
    final data = {
      'version': '1.0.0',
      'exported_at': DateTime.now().toIso8601String(),
      'user': {
        'device_id': await _getDeviceId(),
        'created_at': await _getUserCreatedAt(),
      },
      'transactions': await transactionRepository.getAll(),
      'settings': await settingsRepository.getAll(),
      'reports': await reportRepository.getAll(),
    };
    
    final json = jsonEncode(data);
    final directory = await getApplicationDocumentsDirectory();
    final file = File('${directory.path}/sentinelpay_export_${DateTime.now().millisecondsSinceEpoch}.json');
    await file.writeAsString(json);
    
    return file;
  }
  
  Future<void> deleteAllData() async {
    // Show confirmation dialog first
    final confirmed = await _showDeleteConfirmation();
    if (!confirmed) return;
    
    // Delete local database
    await database.delete();
    
    // Request backend deletion
    try {
      await api.post('/api/v1/user/delete', {
        'device_id': await _getDeviceId(),
      });
    } catch (e) {
      // Continue even if backend fails
    }
    
    // Clear secure storage
    await secureStorage.deleteAll();
    
    // Navigate to onboarding
    navigateToOnboarding();
  }
}
```

**Milestone**: M9 (Settings)  
**Time Added**: +5 minutes

---

## HIGH PRIORITY ADDITIONS (Strongly Recommended)

### 8. Full-Text Search Index

**Add to**: M2 (Database)

```sql
CREATE VIRTUAL TABLE transactions_fts USING fts5(
  merchant_name, upi_id, content='transactions', content_rowid='id'
);

CREATE TRIGGER transactions_fts_insert AFTER INSERT ON transactions
BEGIN
  INSERT INTO transactions_fts(rowid, merchant_name, upi_id)
  VALUES (new.rowid, new.merchant_name, new.upi_id);
END;
```

**Time Added**: +2 minutes

---

### 9. Pagination

**Add to**: M8 (History)

```dart
class TransactionRepository {
  Future<PagedResult<Transaction>> getTransactions({
    int page = 0,
    int pageSize = 50,
  }) async {
    final offset = page * pageSize;
    final results = await db.query(
      'transactions',
      orderBy: 'timestamp DESC',
      limit: pageSize,
      offset: offset,
    );
    
    return PagedResult(
      items: results.map((r) => Transaction.fromMap(r)).toList(),
      hasMore: results.length == pageSize,
    );
  }
}
```

**Time Added**: +2 minutes

---

### 10. Retry Logic

**Add to**: M2 (Repository)

```dart
Future<T> retryWithBackoff<T>(
  Future<T> Function() operation, {
  int maxAttempts = 3,
}) async {
  for (int attempt = 1; attempt <= maxAttempts; attempt++) {
    try {
      return await operation();
    } catch (e) {
      if (attempt == maxAttempts) rethrow;
      await Future.delayed(Duration(seconds: math.pow(2, attempt - 1).toInt()));
    }
  }
  throw Exception('Unreachable');
}
```

**Time Added**: +3 minutes

---

### 11. Performance Tests

**Add to**: M4 (Fraud Engine)

```dart
test('fraud analysis completes within 300ms', () async {
  final stopwatch = Stopwatch()..start();
  await fraudEngine.analyze(testFeatures);
  stopwatch.stop();
  expect(stopwatch.elapsedMilliseconds, lessThan(300));
});
```

**Time Added**: +5 minutes

---

### 12. Circuit Breaker

**Add to**: M9 (Community)

```dart
class CircuitBreaker {
  int _failureCount = 0;
  DateTime? _openedAt;
  
  Future<T> execute<T>(Future<T> Function() operation) async {
    if (_openedAt != null && 
        DateTime.now().difference(_openedAt!) < Duration(minutes: 1)) {
      throw CircuitBreakerOpenException();
    }
    
    try {
      final result = await operation();
      _failureCount = 0;
      return result;
    } catch (e) {
      _failureCount++;
      if (_failureCount >= 3) {
        _openedAt = DateTime.now();
      }
      rethrow;
    }
  }
}
```

**Time Added**: +5 minutes

---

## UPDATED TIMELINE

**Original**: 4h 50min  
**Additions**: +45 min  
**New Total**: 5h 35min

**Mitigation**: Community features (M9) are now OPTIONAL.  
If time-constrained, skip M9 entirely, saves 30 minutes.

**Absolute Minimum Timeline**: 5h 5min (without M9)

---

## IMPLEMENTATION CHECKLIST

### Before Starting M1
- [ ] Review all required additions
- [ ] Understand abstraction layers
- [ ] Accept 45-minute timeline increase

### During M2 (Database)
- [ ] Add data retention trigger
- [ ] Add FTS index
- [ ] Add retry logic
- [ ] Test migration

### During M4 (Fraud Engine)
- [ ] Implement FraudDetector interface
- [ ] Make rules implement interface
- [ ] Add performance tests
- [ ] Validate <300ms target

### During M9 (Community) — CRITICAL
- [ ] Backend rate limiting
- [ ] Report validation
- [ ] Remote config endpoint
- [ ] Remote config client
- [ ] Circuit breaker
- [ ] Data export/deletion
- [ ] Test all additions

### Before M10 (Polish)
- [ ] Verify all critical additions work
- [ ] Run performance tests
- [ ] Validate GDPR compliance
- [ ] Test offline mode
- [ ] Document limitations

---

**Status**: ✅ UPDATES DOCUMENTED

**Next**: Incorporate into frozen architecture before implementation
