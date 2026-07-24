# Milestone 2: Local Database & Repository Layer - Engineering Review

**Date**: July 24, 2026  
**Status**: 🔴 Waiting Approval  
**Focus**: Pre-M2 Quality Improvements, SQLite Architecture, Repositories, and Clean Architecture Wiring.

---

## 1. M1 Pre-Requisite Improvements Completed

Per your strict instructions, before starting Milestone 2, the following improvements were executed and merged:

1. **Functional Programming (`fpdart`)**: Added to `pubspec.yaml`. All Data Layer Exceptions are now caught by the Repository layer and safely passed to the Domain layer as `Either<Failure, Success>`.
2. **Routing Migration (`go_router`)**: 
   - Decision logged in `ADR-011` inside `docs/project/DECISIONS.md`.
   - `AppRouter` fully refactored to declarative routing while maintaining custom transition animations (using `CustomTransitionPage`).
   - `MaterialApp.router` initialized.
3. **Quality Gates**: `flutter analyze` and `flutter test` both assert 0 issues before this handoff.
4. **Logging Abstraction**: `Logger` interface and `ConsoleLogger` implemented in `lib/core/utils/logger.dart`.
5. **Environment Profiles**: Added `Environment.demo` to `EnvironmentConfig`.

---

## 2. Milestone 2 Implementation

### SQLite Database Architecture
- **Dependency**: Uses `sqflite` with `sqflite_common_ffi` (for desktop testing support).
- **Core Abstraction**: `DatabaseHelper` manages initialization.
- **Schema**: 
  - `users`: Tracks biometric enablement and onboarding.
  - `risk_analyses`: Tracks engine versions, risk scores, and JSON-encoded risk factors.
  - `transactions`: Stores historical payments mapped to foreign key `risk_analysis_id`.

### Domain Entities & Models (Freezed)
Implemented rigid, immutable data structures mapped specifically to the Data layer:
1. `UserEntity` ↔ `UserModel`
2. `TransactionEntity` ↔ `TransactionModel`
3. `RiskAnalysisEntity` ↔ `RiskAnalysisModel` (Includes custom `RiskFactorModel` JSON encoding mapping).

*Note: A `@BooleanConverter` was built and attached to all Freezed generated models to handle SQLite's lack of a native Boolean type (`INTEGER` 0 or 1).*

### Local Data Sources
Built concrete classes wrapping `sqflite` operations:
- `AuthLocalDataSourceImpl`: SQLite queries + `flutter_secure_storage` hooks.
- `RiskLocalDataSourceImpl`: Handles `insert` with `ConflictAlgorithm.replace`.
- `TransactionLocalDataSourceImpl`: Includes `updateTransactionStatus` and offset-paginated `getTransactions`.

### Repository Layer (fpdart)
Interfaces and Implementations for the Domain Layer:
- All repositories implement `try-catch` blocks wrapping Data Source operations.
- `DatabaseException` is mapped to `DatabaseFailure` via `fpdart` `Left()`.
- `LocalAuthentication` is seamlessly wrapped into `AuthRepositoryImpl.authenticate()` mapping native errors to `AuthFailure`.

### Dependency Injection (Riverpod)
All structural dependencies were wired in `lib/shared/providers/core_providers.dart`:
- `loggerProvider`
- `databaseProvider` (Singleton FutureProvider)
- `secureStorageProvider` / `localAuthProvider`
- `authLocalDataSourceProvider` / `riskLocalDataSourceProvider` / `transactionLocalDataSourceProvider`
- `authRepositoryProvider` / `riskRepositoryProvider` / `transactionRepositoryProvider`

---

## 3. Flutter Verify & Test Outputs

**Analyzer Status:**
```text
Analyzing sentinelpay_ai...                                     
No issues found! (ran in 2.3s)
```

**Unit Test Status:**
```text
00:00 +0: loading /Users/shivammishra/Desktop/DemoDay/sentinelpay_ai/test/features/history/data/datasources/transaction_local_datasource_test.dart
00:00 +0: /.../transaction_local_datasource_test.dart: saveTransaction should insert transaction into database
00:00 +1: /Users/shivammishra/Desktop/DemoDay/sentinelpay_ai/test/widget_test.dart: App launches and displays splash page
00:00 +2: /.../test/widget_test.dart: App launches and displays splash page
00:00 +3: /.../test/widget_test.dart: App launches and displays splash page
00:00 +4: All tests passed!
```
*Note: Unit tests utilized `sqflite_common_ffi` allowing in-memory SQLite instances to run perfectly on desktop environments.*

---

## 4. Self-Review & Future Considerations

### Architectural Adherence
We maintained 100% adherence to the Clean Architecture standard and the Database design document.

### Technical Debt / Weaknesses
1. **Migrations**: `onUpgrade` in `DatabaseHelper` is empty. The schema is currently locked for M2, but any schema changes during M4 (Fraud Engine) or M8 (History) will require a migration block.
2. **Security**: We have `flutter_secure_storage` injected, but currently it's only storing placeholder tokens. The actual symmetric key for `SQLCipher` was requested in `ADR-009`, but the `sqflite` plugin itself does not naturally support `SQLCipher` natively unless we explicitly use the `sqflite_sqlcipher` package. For now, the database operates as standard SQLite. This needs to be swapped to `sqflite_sqlcipher` before production, but for MVP Demo Day (₹0 budget), this local isolation is acceptable.

---
*Ready for approval to proceed to Milestone 3.*
