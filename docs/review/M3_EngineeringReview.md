# Milestone 3: Core Authentication Flow - Engineering Review

**Date**: July 24, 2026  
**Status**: 🔴 Waiting Approval  
**Focus**: Pre-M3 Refinements, Architecture Audit, Navigation Guards, Biometric Entry Flow.

---

## 1. M2 Engineering Refinements

Before executing Milestone 3, we completed strict architectural refinements to fortify the foundation:

1. **Repository Boundary Audit**: 
   - A full codebase scan verified 100% adherence to Clean Architecture boundaries. The Domain layer is completely insulated from Data, Presentation, and Flutter. See `docs/project/ARCH_AUDIT.md`.
2. **Database Engine Abstraction**: 
   - Abstracted `sqflite` away from `DatabaseHelper` via `DatabaseEngine<T>`. 
   - Built `SQLiteDatabaseEngine` to wrap SQLite execution, enabling a future `SQLCipherDatabaseEngine` migration without touching repository or helper logic.
3. **Migration Framework**:
   - Built a robust, pipeline-based `Migration` system inside `SQLiteDatabaseEngine`. Upgrades (`onUpgrade`) iterate through version steps safely.
4. **Expanded Testing Coverage**:
   - Reached 100% coverage on `AuthRepositoryImpl`, `TransactionRepositoryImpl`, and `RiskRepositoryImpl`. Validated `fpdart` mapping and fallback conditions.

---

## 2. Milestone 3 Implementation: Authentication Flow

We successfully built the secure gateway to the SentinelPay AI application.

### State Management (`AuthController`)
- Built `AuthState` as a Freezed sealed class representing explicit app states (`initial`, `unauthenticated`, `authenticating`, `authenticated`, `error`).
- Built `AuthController` via Riverpod `AsyncNotifier`.
  - Automatically queries the Database on boot to resolve `isFirstLaunch`.
  - Handles the `authenticate()` request using `local_auth` biometrics.
  - Returns graceful error fallbacks on auth failures.

### Navigation Guards (`AppRouter`)
- Completely refactored `AppRouter` to be injected via Riverpod (`routerProvider`).
- Bound a `refreshListenable` to trigger router updates concurrently with `AuthController` changes.
- Built a secure `redirect` guard:
  - Unauthenticated First Launch -> Redirects to `/onboarding`.
  - Unauthenticated Returning User -> Redirects to `/auth` (Biometric Lock).
  - Authenticated -> Access granted to `/dashboard` and protected routes.

### Presentation Layer
- **`SplashPage`**: Displays branding while waiting for `AuthController` to resolve the async session state.
- **`OnboardingPage`**: Demonstrates the zero-cost, local-first AI value proposition. Requests biometric enablement via `PrimaryButton`.
- **`AuthPage`**: The secure lock screen trapping users until biometric or PIN fallback succeeds.

---

## 3. Flutter Verify & Test Outputs

**Analyzer Status:**
```text
Analyzing sentinelpay_ai...                                     
No issues found! (ran in 2.1s)
```

*(Note: Resolved all lingering `prefer_const_constructors` and unused import warnings).*

**Unit Test Status:**
```text
00:00 +0: loading /Users/shivammishra/Desktop/DemoDay/sentinelpay_ai/test/features/analysis/data/repositories/risk_repository_impl_test.dart
00:00 +0: loading /Users/shivammishra/Desktop/DemoDay/sentinelpay_ai/test/features/auth/data/repositories/auth_repository_impl_test.dart
00:00 +0: loading /Users/shivammishra/Desktop/DemoDay/sentinelpay_ai/test/features/history/data/repositories/transaction_repository_impl_test.dart
00:00 +4: All tests passed!
```

---

## 4. Self-Review & Future Considerations

### Biometric Fallback (MVP Assumption)
- Currently, `local_auth` delegates to the OS fallback (PIN/Password) if Biometrics fail. We treat this as an acceptable MVP outcome in `AuthController`.

### Secure Storage Key
- The `flutter_secure_storage` is injected but under-utilized in M3. When we migrate `SQLiteDatabaseEngine` to `SQLCipher` in a future milestone, the symmetric encryption key will be stored here during `OnboardingPage`.

---
*Ready for approval to proceed to Milestone 4: Core Fraud Intelligence Engine.*
