# Database Architecture

Version: 1.0  
Status: FROZEN  
Date: July 24, 2026

---

## Strategy

**Local-First Hybrid Storage**:
- **Primary**: Device SQLite (sqflite with SQLCipher encryption)
- **Secondary**: Supabase PostgreSQL (community data sync only)

---

## Local Database Schema (SQLite)

### Tables

#### users
```sql
CREATE TABLE users (
  id TEXT PRIMARY KEY,
  device_id TEXT UNIQUE NOT NULL,
  biometric_enabled INTEGER DEFAULT 0,
  pin_hash TEXT,
  created_at INTEGER NOT NULL,
  last_login INTEGER
);
```

#### transactions
```sql
CREATE TABLE transactions (
  id TEXT PRIMARY KEY,
  upi_id TEXT NOT NULL,
  merchant_name TEXT NOT NULL,
  amount REAL NOT NULL,
  timestamp INTEGER NOT NULL,
  risk_score REAL,
  risk_level TEXT,
  user_decision TEXT, -- 'proceeded', 'cancelled'
  created_at INTEGER DEFAULT (strftime('%s', 'now'))
);

CREATE INDEX idx_transactions_timestamp ON transactions(timestamp DESC);
CREATE INDEX idx_transactions_merchant ON transactions(merchant_name);
```

#### risk_analyses
```sql
CREATE TABLE risk_analyses (
  id TEXT PRIMARY KEY,
  transaction_id TEXT NOT NULL,
  risk_score REAL NOT NULL,
  risk_level TEXT NOT NULL,
  explanation_summary TEXT,
  triggered_rules TEXT, -- JSON array
  confidence REAL,
  created_at INTEGER NOT NULL,
  FOREIGN KEY (transaction_id) REFERENCES transactions(id)
);
```

#### community_reports_queue
```sql
CREATE TABLE community_reports_queue (
  id TEXT PRIMARY KEY,
  report_type TEXT NOT NULL,
  identifier TEXT NOT NULL,
  scam_category TEXT NOT NULL,
  description TEXT,
  synced INTEGER DEFAULT 0,
  created_at INTEGER NOT NULL,
  synced_at INTEGER
);

CREATE INDEX idx_reports_synced ON community_reports_queue(synced);
```

#### trust_score_cache
```sql
CREATE TABLE trust_score_cache (
  identifier TEXT PRIMARY KEY,
  trust_score REAL NOT NULL,
  report_count INTEGER DEFAULT 0,
  last_updated INTEGER NOT NULL,
  expires_at INTEGER NOT NULL
);
```

---

## Supabase Schema (PostgreSQL)

### Tables

#### devices
```sql
CREATE TABLE devices (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  device_id UUID UNIQUE NOT NULL,
  device_info JSONB,
  created_at TIMESTAMP DEFAULT NOW()
);

CREATE INDEX idx_devices_device_id ON devices(device_id);
```

#### community_reports
```sql
CREATE TABLE community_reports (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  device_id UUID NOT NULL,
  report_type VARCHAR(50) NOT NULL,
  identifier VARCHAR(255) NOT NULL,
  scam_category VARCHAR(50) NOT NULL,
  description TEXT,
  created_at TIMESTAMP DEFAULT NOW()
);

CREATE INDEX idx_reports_identifier ON community_reports(identifier);
CREATE INDEX idx_reports_created_at ON community_reports(created_at DESC);
```

#### trust_scores
```sql
CREATE TABLE trust_scores (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  identifier VARCHAR(255) UNIQUE NOT NULL,
  trust_score REAL DEFAULT 100.0,
  report_count INTEGER DEFAULT 0,
  last_updated TIMESTAMP DEFAULT NOW()
);

CREATE INDEX idx_trust_scores_identifier ON trust_scores(identifier);
```

---

## Repository Pattern

```dart
abstract class TransactionRepository {
  Future<List<Transaction>> getTransactionHistory({int limit = 100});
  Future<void> saveTransaction(Transaction transaction);
  Future<Transaction?> getTransactionById(String id);
  Future<List<Transaction>> searchTransactions(String query);
}

class LocalTransactionRepository implements TransactionRepository {
  final Database db;

  @override
  Future<List<Transaction>> getTransactionHistory({int limit = 100}) async {
    final results = await db.query(
      'transactions',
      orderBy: 'timestamp DESC',
      limit: limit,
    );
    return results.map((row) => Transaction.fromMap(row)).toList();
  }

  @override
  Future<void> saveTransaction(Transaction transaction) async {
    await db.insert(
      'transactions',
      transaction.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }
}
```

---

## Sync Strategy

```dart
class CommunityReportSyncService {
  final LocalDatabase localDb;
  final SupabaseClient supabase;

  Future<void> syncPendingReports() async {
    final pending = await localDb.query(
      'community_reports_queue',
      where: 'synced = ?',
      whereArgs: [0],
    );

    for (final report in pending) {
      try {
        await supabase.from('community_reports').insert({
          'device_id': report['device_id'],
          'report_type': report['report_type'],
          'identifier': report['identifier'],
          'scam_category': report['scam_category'],
          'description': report['description'],
        });

        await localDb.update(
          'community_reports_queue',
          {'synced': 1, 'synced_at': DateTime.now().millisecondsSinceEpoch},
          where: 'id = ?',
          whereArgs: [report['id']],
        );
      } catch (e) {
        // Retry later
        continue;
      }
    }
  }
}
```

---

## Migrations

```dart
class DatabaseMigrations {
  static Future<void> migrate(Database db, int oldVersion, int newVersion) async {
    if (oldVersion < 2) {
      await db.execute('''
        ALTER TABLE transactions ADD COLUMN user_decision TEXT;
      ''');
    }
    
    if (oldVersion < 3) {
      await db.execute('''
        CREATE TABLE trust_score_cache (
          identifier TEXT PRIMARY KEY,
          trust_score REAL NOT NULL,
          report_count INTEGER DEFAULT 0,
          last_updated INTEGER NOT NULL,
          expires_at INTEGER NOT NULL
        );
      ''');
    }
  }
}
```

**Status**: ✅ FROZEN
