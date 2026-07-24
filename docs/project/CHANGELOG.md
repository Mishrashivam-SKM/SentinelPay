# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/).

---

## [Unreleased]

### Added
- **M6**: Premium AI Analysis Experience (`AnalysisPage`) with 60fps animations.
- **M6**: `AnimatedRiskGauge`, `ExplainabilityCard`, `ConfidenceMeter`, and `RiskFactorChips` implementations.
- **M6**: `AnalysisTimelineView` visualizing layered intelligence processing.
- **M5 Refinements**: Robust UPI Parsing extracting all standard UPI payload variables natively.
- **M5 Refinements**: Native `TorchState` reflection correctly reacting to hardware availability in scanner.
- **M5 Refinements**: Processing locks and camera freeze integration upon successful scans.
- **M2 Refinements**: `v2` Database Migration successfully capturing extra UPI fields.
- **M5**: `QRScannerPage` with native `mobile_scanner` integration and haptics.
- **M5**: `ScannerController` Riverpod implementation for state handling.
- **M5**: AI Processing fallback UI and UPI ID extraction.
- **M4 Refinements**: `ConfidenceEngine` for calculating real trust scores.
- **M4 Refinements**: Time-decay exponential logic for `CommunityIntelligenceLayer`.
- **M4 Refinements**: True local historical statistics calculation for `FeatureExtractionLayer`.
- **M4 Refinements**: 100% Mockito unit tests for `FraudIntelligenceEngine`.
- **M4**: 5 Intelligence Layers (`RuleBasedLayer`, `StatisticalLayer`, `DeviceIntelligenceLayer`, `CommunityIntelligenceLayer`, `FeatureExtractionLayer`).
- **M4**: `RiskFusionEngine` for weighted anomaly aggregation.
- **M4**: `ExplainabilityEngine` for translating scores into localized `RiskExplanation` objects.
- **M4**: `FraudIntelligenceEngine` UseCase facade executing layers concurrently.
- **M4**: `FeatureVector` and `EngineRiskScore` domain data structures.
- **M3**: `SplashPage`, `OnboardingPage`, and `AuthPage` UI.
- **M3**: `AuthController` (Riverpod) handling first-launch state and `local_auth`.
- **M3**: Secure redirect navigation guards in `AppRouter`.
- **M2 Refinements**: `DatabaseEngine` and `Migration` framework.
- **M2 Refinements**: Unit tests for `AuthRepositoryImpl`, `TransactionRepositoryImpl`, and `RiskRepositoryImpl`.
- **M2 Refinements**: Architecture boundary audit (`ARCH_AUDIT.md`).
- **M2**: Local database initialization with SQLite.
- **M2**: Data models and Entities for `User`, `Transaction`, and `RiskAnalysis`.
- **M2**: Local datasources and repository implementations.
- **M2**: Dependency Injection wiring (`core_providers.dart`).
- **M1 Improvements**: `AppLogger` abstraction.
- **M1 Improvements**: `fpdart` dependency.

### Changed
- **M1 Improvements**: Refactored `AppRouter` to use declarative `go_router` (ADR-011).
- **M1 Improvements**: Expanded `EnvironmentConfig` to include Demo environment.

### In Progress
- Milestone 6: Premium AI Analysis Experience (WAITING APPROVAL)

---

## [0.1.0] - 2026-07-24

### Session 2: M1 - Project Foundation Complete

#### Added
- Setup `sentinelpay_ai` Flutter project
- Added dependencies: `flutter_riverpod`, `sqflite`, `mobile_scanner`, `dio`, etc.
- Configured AMOLED-optimized dark mode theme (`AppTheme`)
- Established Clean Architecture folder structure (`features/`, `core/`, `shared/`)
- Implemented `AppConstants`, `RiskLevel` and `ErrorMessages`
- Implemented Typed Failures and Exceptions for error handling
- Created `DateFormatter`, `CurrencyFormatter`, and input `Validators`
- Created `ContextExtensions` and `StringExtensions`
- Configured Named Route Navigation (`AppRouter`)
- Configured global `ProviderScope` and system UI overlay
- Configured strict production linting in `analysis_options.yaml`

## [0.0.1] - 2026-07-24

### Session 1: Documentation Setup & Cleanup

#### Added
- Created `docs/project/CleanupReport.md` - Documentation cleanup analysis and execution report
- Created `docs/project/IMPLEMENTATION_LOG.md` - Milestone-by-milestone execution tracking
- Created `docs/project/PROJECT_STATE.md` - Current project state and progress
- Created `docs/project/HANDOFF.md` - Session handoff document for AI continuity
- Created `docs/project/DECISIONS.md` - Architecture Decision Records (10 ADRs)
- Created `docs/project/CHANGELOG.md` - This file
- Created `docs/project/NEXT_STEPS.md` - Immediate next actions

#### Changed
- Established `docs/architecture/AI_Final.md` as authoritative AI architecture (v3.0)
- Updated documentation structure with clear version tracking
- Clarified M9 (Community Intelligence) as OPTIONAL milestone

#### Moved
- Moved `docs/architecture/AI.md` → `docs/archive/architecture/AI_v1.md`
- Moved `docs/architecture/AI_Revised.md` → `docs/archive/architecture/AI_v2_Revised.md`
- Moved `docs/review/RequiredArchitectureUpdates.md` → `docs/archive/reviews/`
- Moved `docs/review/AI_Architecture_Comparison.md` → `docs/archive/reviews/`

#### Removed
- Removed `docs/review/CleanupReport.md` (superseded by docs/project/CleanupReport.md)

#### Documentation
- Documented 10 Architecture Decision Records (ADRs)
- Established authoritative document registry
- Created implementation tracking structure
- Preserved decision history in archive/

---

## Project Metadata

### Version Numbering
- Format: `MAJOR.MINOR.PATCH`
- Pre-release: `0.x.x` (before Demo Day)
- Demo Day: `1.0.0`
- Post-demo: `1.1.0+`

### Current Version: 0.0.1
- **Status**: Pre-implementation
- **Branch**: main (or development)
- **Milestone**: Pre-M1
- **Next Version**: 0.1.0 (after M1 complete)

---

## Milestone Version Mapping

| Milestone | Version | Status |
|-----------|---------|--------|
| Pre-M1 | 0.0.1 | CURRENT |
| M1 Complete | 0.1.0 | PLANNED |
| M2 Complete | 0.2.0 | PLANNED |
| M3 Complete | 0.3.0 | PLANNED |
| M4 Complete | 0.4.0 | PLANNED |
| M5 Complete | 0.5.0 | PLANNED |
| M6 Complete | 0.6.0 | PLANNED |
| M7 Complete | 0.7.0 | PLANNED |
| M8 Complete | 0.8.0 | PLANNED |
| M9 Complete | 0.9.0 | OPTIONAL |
| M10 Complete | 1.0.0 | DEMO DAY |

---

## Architecture Changes

### ADR-001: Hybrid Layered Fraud Intelligence Platform
**Date**: 2026-07-24  
**Impact**: Defines entire AI architecture  
**Status**: ACCEPTED, FROZEN

### ADR-002: Zero-Cost Technology Stack
**Date**: 2026-07-24  
**Impact**: Determines all technology choices  
**Status**: ACCEPTED, FROZEN

### ADR-003: Local-First Architecture
**Date**: 2026-07-24  
**Impact**: Primary storage on device, Supabase secondary  
**Status**: ACCEPTED, FROZEN

### ADR-004: Dark Mode Only for MVP
**Date**: 2026-07-24  
**Impact**: Single theme for Demo Day  
**Status**: ACCEPTED, FROZEN

### ADR-005: M9 Community Intelligence as Optional
**Date**: 2026-07-24  
**Impact**: Timeline flexibility  
**Status**: ACCEPTED, FROZEN

### ADR-006: AI_Final.md as Authoritative Architecture
**Date**: 2026-07-24  
**Impact**: Single source of truth for AI architecture  
**Status**: ACCEPTED, FROZEN

### ADR-007: Clean Architecture + Repository Pattern
**Date**: 2026-07-24  
**Impact**: Flutter app structure  
**Status**: ACCEPTED, FROZEN

### ADR-008: Flutter + Riverpod State Management
**Date**: 2026-07-24  
**Impact**: State management approach  
**Status**: ACCEPTED, FROZEN

### ADR-009: SQLite + SQLCipher for Local Storage
**Date**: 2026-07-24  
**Impact**: Local database implementation  
**Status**: ACCEPTED, FROZEN

### ADR-010: Supabase Free for Community Data
**Date**: 2026-07-24  
**Impact**: Cloud database choice  
**Status**: ACCEPTED, FROZEN

---

## Dependencies

### Current Dependencies
None yet (project not initialized)

### Planned Dependencies (M1)
- flutter: SDK 3.24+
- riverpod: ^2.5.0
- flutter_riverpod: ^2.5.0
- sqflite: ^2.3.0
- flutter_secure_storage: ^9.0.0
- local_auth: ^2.2.0
- qr_code_scanner: ^1.0.1
- dio: ^5.4.0
- crypto: ^3.0.3

### Future Dependencies (Post-M1)
- Will be added as needed per milestone

---

## Breaking Changes

None yet (pre-implementation)

---

## Migration Guide

Not applicable yet (pre-implementation)

---

## Known Issues

None yet (pre-implementation)

---

## Performance Improvements

None yet (pre-implementation)

---

## Security Updates

None yet (pre-implementation)

---

## Contributors

- AI Organization (Documentation Setup)
- Awaiting: Implementation Team

---

**Last Updated**: 2026-07-24  
**Current Version**: 0.0.1  
**Next Version**: 0.1.0 (after M1)
