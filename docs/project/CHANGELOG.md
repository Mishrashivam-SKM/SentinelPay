# Changelog

All notable changes to this project will be documented in this file.
Format based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/).

---

## [1.0.0] - 2026-07-25 — Demo Day Release

### Added
- **M10**: Seed data script generating 15 `AnalysisSession` records on first launch.
- **M10**: Bottom navigation (Dashboard, History, Community) across all core pages.
- **M10**: Dead code cleanup (settings route, _PlaceholderPage, placeholder comments removed).
- **M9**: `CommunityPage` with community trust score, scam alert feed, and educational awareness cards.
- **M9**: Report Suspicious QR/UPI mock flow.
- **M8**: `HistoryPage` with AMOLED design, search bar, risk-level filter chips, and timeline list.
- **M8**: `HistoryNotifier` (AsyncNotifier) for async state with search and filter support.
- **M8**: `getAllSessions` and `searchSessions` on `AnalysisSessionLocalDataSource` and `AnalysisSessionRepository`.
- **M8**: Tap-to-replay navigating to `AnalysisPage` with full `AnalysisSession`.
- **M7**: `AnalysisSession` immutable aggregate root (freezed) as single source of truth.
- **M7**: Hybrid persistence: relational columns + JSON blobs in `analysis_sessions` table (v3 migration).
- **M7**: `DashboardSummaryEntity`, `DashboardRepository`, `DashboardController`, `DashboardPage`.
- **M7**: Dashboard displays real engine stats. Device Trust / Community Alerts show "Unavailable" with tooltips.
- **M6**: `AnalysisPage` with progressive intelligence reveal and staggered animations.
- **M6**: `AnimatedRiskGauge`, `ExplainabilityCard`, `ConfidenceMeter`, `RiskFactorChips`, `AnalysisTimelineView`.
- **M5**: `QRScannerPage` with native `mobile_scanner` and haptic feedback.
- **M5**: UPI payload parser extracting all standard fields (pa, pn, am, tn, tr, mc, cu).
- **M5**: Manual UPI entry fallback with structured validation.
- **M4**: 5-Layer Hybrid Fraud Intelligence Engine.
- **M4**: `RiskFusionEngine`, `ConfidenceEngine`, `ExplainabilityEngine`.
- **M4**: `FraudIntelligenceEngine` orchestrator with concurrent layer execution.
- **M3**: Biometric authentication via `local_auth`.
- **M3**: `AuthController` (Riverpod) with `freezed` `AuthState`.
- **M3**: Auth redirect guards in `go_router`.
- **M3**: `SplashPage`, `OnboardingPage`, `AuthPage`.
- **M2**: SQLite database with `DatabaseEngine` abstraction and `Migration` pipeline.
- **M2**: Domain Entities, Data Models (freezed + json_serializable), Repository Implementations.
- **M2**: `fpdart` `Either<Failure, T>` pattern.
- **M2**: Riverpod DI wiring via `core_providers.dart`.
- **M1**: Flutter project with Clean Architecture folder structure.
- **M1**: AMOLED dark theme, design system constants, typed failures/exceptions.
- **M1**: `go_router` navigation with custom transitions.

### Removed
- Dead `settings` route and `_PlaceholderPage` widget.
- Empty `features/settings/` directory.
- Placeholder comments in production code.

---

## Version Mapping

| Milestone | Version |
|-----------|---------|
| M1-M10 Complete | 1.0.0 (Demo Day) |

---

**Current Version**: 1.0.0  
**Last Updated**: 2026-07-25
