# Architecture Decision Records (ADR)

**Project**: SentinelPay AI  
**Last Updated**: July 24, 2026

---

## Purpose

This document records all significant architectural and implementation decisions with their context, consequences, and rationale.

**Format**: Each decision includes:
- Decision ID
- Date
- Status (PROPOSED, ACCEPTED, SUPERSEDED)
- Context
- Decision
- Consequences
- Alternatives Considered

---

## Decision Index

| ID | Title | Status | Date |
|----|-------|--------|------|
| ADR-001 | Hybrid Layered Fraud Intelligence Platform | ACCEPTED | 2026-07-24 |
| ADR-002 | Zero-Cost Technology Stack | ACCEPTED | 2026-07-24 |
| ADR-003 | Local-First Architecture | ACCEPTED | 2026-07-24 |
| ADR-004 | Dark Mode Only for MVP | ACCEPTED | 2026-07-24 |
| ADR-005 | M9 Community Intelligence as Optional | ACCEPTED | 2026-07-24 |
| ADR-006 | AI_Final.md as Authoritative Architecture | ACCEPTED | 2026-07-24 |
| ADR-007 | Clean Architecture + Repository Pattern | ACCEPTED | 2026-07-24 |
| ADR-008 | Flutter + Riverpod State Management | ACCEPTED | 2026-07-24 |
| ADR-009 | SQLite + SQLCipher for Local Storage | ACCEPTED | 2026-07-24 |
| ADR-010 | Supabase Free for Community Data | ACCEPTED | 2026-07-24 |
| ADR-011 | Routing Architecture Migration (go_router) | ACCEPTED | 2026-07-24 |
| ADR-012 | Premium Analysis UI & Explainability Components | ACCEPTED | 2026-07-24 |
| ADR-013 | AnalysisSession as Immutable Aggregate Root | ACCEPTED | 2026-07-24 |
| ADR-014 | Hybrid Persistence (Relational + JSON) | ACCEPTED | 2026-07-24 |
| ADR-015 | Architecture Freeze after M7 | ACCEPTED | 2026-07-24 |
| ADR-016 | Never Fabricate Intelligence | ACCEPTED | 2026-07-24 |

---

## ADR-001: Hybrid Layered Fraud Intelligence Platform

**Date**: 2026-07-24  
**Status**: ACCEPTED  
**Deciders**: Elite Software Organization

### Context
Need fraud detection that:
- Works offline (no network dependency)
- Costs ₹0 (no paid AI APIs)
- Provides explainable results
- Can evolve to ML later
- Performs <300ms analysis

### Decision
Implement a **Hybrid Layered Fraud Intelligence Platform** with:
- Layer 1: Feature Engineering (15-20 features)
- Layer 2: Deterministic Intelligence (6 rule-based detectors)
- Layer 3: Statistical Intelligence (Z-score anomaly detection)
- Layer 4: Device Intelligence (trust scoring)
- Layer 5: Community Intelligence (crowdsourced reports)
- Risk Fusion Engine (combines all signals)
- Evidence Engine (feature contributions)
- Explainability Engine (multi-level explanations)

### Consequences
**Positive**:
- ✅ Zero-cost MVP
- ✅ Fully explainable decisions
- ✅ Offline-capable
- ✅ <300ms latency
- ✅ Production-proven approach (similar to Stripe)
- ✅ Clear evolution path to ML

**Negative**:
- ⚠️ More complex than pure rule-based
- ⚠️ Requires careful feature engineering
- ⚠️ Initial accuracy ~80% (acceptable for MVP)

### Alternatives Considered
1. **Pure Rule-Based**: Too simplistic, won't scale
2. **Pure ML Model**: Needs training data (not available), not explainable
3. **LLM API (Gemini)**: Costs money, 2-5s latency, not offline
4. **Hybrid (Selected)**: Best of all approaches

---

## ADR-002: Zero-Cost Technology Stack

**Date**: 2026-07-24  
**Status**: ACCEPTED  
**Deciders**: Elite Software Organization

### Context
Constraint: ₹0 monthly budget for demo and initial launch.

### Decision
Use only zero-cost technologies:
- Flutter (open-source, cross-platform)
- Riverpod (open-source state management)
- SQLite + SQLCipher (open-source, on-device)
- FastAPI (open-source backend)
- Render Free (750 hrs/month)
- Supabase Free (500MB PostgreSQL)
- GitHub Actions (2000 mins/month)

### Consequences
**Positive**:
- ✅ No monthly costs
- ✅ No credit card required
- ✅ Production-ready tools
- ✅ Clear upgrade path

**Negative**:
- ⚠️ Render Free has cold start latency (~30s)
- ⚠️ Supabase Free has 500MB limit
- ⚠️ GitHub Actions limited to 2000 mins/month

**Mitigations**:
- Backend warmup script for demo
- Local-first architecture (Supabase optional)
- Efficient CI/CD pipeline

### Alternatives Considered
1. **Paid hosting**: Eliminated by cost constraint
2. **Firebase**: Requires credit card verification
3. **AWS Free Tier**: Complex setup, credit card required
4. **Selected Stack**: Meets all requirements

---

## ADR-003: Local-First Architecture

**Date**: 2026-07-24  
**Status**: ACCEPTED  
**Deciders**: Staff Engineer + Backend Engineer

### Context
Need to minimize backend dependency for:
- Performance (<300ms analysis)
- Privacy (sensitive transaction data)
- Offline capability
- Cost reduction

### Decision
**Primary**: Device SQLite (all user data, fraud detection)  
**Secondary**: Supabase (community intelligence only)

All core features work offline:
- Fraud detection
- Transaction history
- Dashboard
- QR scanning
- Biometric auth

Community features degrade gracefully when offline (queue and sync).

### Consequences
**Positive**:
- ✅ <300ms fraud analysis (no network latency)
- ✅ Full offline capability
- ✅ Privacy-preserving
- ✅ Lower backend costs
- ✅ Better UX

**Negative**:
- ⚠️ No multi-device sync in MVP
- ⚠️ Device loss = data loss (no cloud backup in MVP)

**Future Enhancement**:
- Phase 2: Optional encrypted cloud backup
- Phase 3: Multi-device sync

---

## ADR-004: Dark Mode Only for MVP

**Date**: 2026-07-24  
**Status**: ACCEPTED  
**Deciders**: Design Systems Lead + UX Lead

### Context
Timeline constraint (5h 35min) requires prioritization. Supporting both light and dark modes doubles UI/UX work.

### Decision
Dark mode ONLY for Demo Day MVP.
- AMOLED-optimized pure black background
- Premium aesthetic (Apple Wallet, Linear inspiration)
- Architecture supports future light theme (no hardcoding)

### Consequences
**Positive**:
- ✅ Reduces design work by 40%
- ✅ Single color palette to test
- ✅ Premium, cohesive aesthetic
- ✅ Better battery life on AMOLED screens

**Negative**:
- ⚠️ May alienate light-mode users
- ⚠️ Accessibility concern for light-sensitive users

**Mitigation**:
- Phase 2: Add light mode
- Phase 2: Add automatic theme switching
- Architecture ready for theme addition

---

## ADR-005: M9 Community Intelligence as Optional

**Date**: 2026-07-24  
**Status**: ACCEPTED  
**Deciders**: Principal Engineer + VP Product

### Context
M9 (Community Intelligence) adds 30 minutes to timeline but is not critical path. Time may run short.

### Decision
M9 is **OPTIONAL** stretch goal.
- Keep interfaces ready for future implementation
- Skip if behind schedule
- Does NOT compromise core Fraud Intelligence Platform

**Must-Have for Demo**:
- M1-M8 (core functionality)
- M10 (polish)

### Consequences
**Positive**:
- ✅ 30-minute time buffer
- ✅ Allows focus on critical path
- ✅ Reduces risk of incomplete demo

**Negative**:
- ⚠️ Loses "Community Intelligence" differentiator for demo
- ⚠️ Trust scores won't be demo-able

**Mitigation**:
- Architecture includes Community Intelligence layer
- Can mention as "planned feature" during demo
- Can implement post-demo before launch

---

## ADR-006: AI_Final.md as Authoritative Architecture

**Date**: 2026-07-24  
**Status**: ACCEPTED  
**Deciders**: Principal ML Engineer + Staff Engineer

### Context
Multiple AI architecture documents existed:
- AI.md (v1.0, original)
- AI_Revised.md (v2.0, second iteration)
- AI_Final.md (v3.0, marked FINAL and FROZEN)

### Decision
**AI_Final.md** is the authoritative architecture document.
- Version: 3.0 (FINAL)
- Status: FROZEN
- Supersedes: AI.md, AI_Revised.md

Previous versions archived to `docs/archive/architecture/` for decision history.

### Consequences
**Positive**:
- ✅ Single source of truth
- ✅ No ambiguity
- ✅ Clean documentation structure

**Negative**:
- None (superseded versions preserved in archive)

---

## ADR-007: Clean Architecture + Repository Pattern

**Date**: 2026-07-24  
**Status**: ACCEPTED  
**Deciders**: Principal Frontend Engineer

### Context
Need maintainable, testable, scalable architecture for production launch after demo.

### Decision
Implement **Clean Architecture** with:
- **Presentation Layer**: Pages, Widgets, Providers (Riverpod)
- **Domain Layer**: Entities, Repository Interfaces, Use Cases
- **Data Layer**: Models, Repository Implementations, Data Sources

**Repository Pattern** for data access:
- Abstract interfaces in domain layer
- Concrete implementations in data layer
- Swappable data sources (local, remote)

### Consequences
**Positive**:
- ✅ Clear separation of concerns
- ✅ Highly testable (unit, integration, widget tests)
- ✅ Swappable components
- ✅ Scalable architecture
- ✅ Industry best practice

**Negative**:
- ⚠️ More boilerplate code
- ⚠️ Steeper learning curve
- ⚠️ +15 minutes to implementation time

**Mitigation**:
- Worth the investment for production readiness
- Reduces technical debt
- Easier to onboard engineers post-demo

---

## ADR-008: Flutter + Riverpod State Management

**Date**: 2026-07-24  
**Status**: ACCEPTED  
**Deciders**: Principal Frontend Engineer + Staff Mobile Engineer

### Context
Need state management solution that is:
- Type-safe
- Compile-time safe
- Testable
- Performant
- Production-proven

### Decision
**Flutter 3.24+** with **Riverpod 2.5+** state management.

### Consequences
**Positive**:
- ✅ Compile-time safety (catches errors early)
- ✅ Easy to test (no context dependency)
- ✅ Excellent performance
- ✅ Provider invalidation and dependency management
- ✅ Growing ecosystem

**Negative**:
- ⚠️ Steeper learning curve than Provider
- ⚠️ More verbose than GetX

### Alternatives Considered
1. **Provider**: Less type-safe
2. **Bloc**: Too much boilerplate
3. **GetX**: Not compile-safe, service locator pattern
4. **Riverpod (Selected)**: Best balance

---

## ADR-009: SQLite + SQLCipher for Local Storage

**Date**: 2026-07-24  
**Status**: ACCEPTED  
**Deciders**: Database Architect + Security Architect

### Context
Need local storage that is:
- Fast (<50ms queries)
- Encrypted (financial data)
- Offline-capable
- Zero-cost
- Production-proven

### Decision
**SQLite with SQLCipher encryption**:
- `sqflite` package for Flutter
- AES-256 encryption at rest
- Secure key storage (flutter_secure_storage)

### Consequences
**Positive**:
- ✅ Fast queries (<50ms)
- ✅ Encrypted at rest (meets security requirements)
- ✅ Offline-capable
- ✅ Zero-cost
- ✅ Production-proven (millions of apps)

**Negative**:
- ⚠️ Device loss = data loss (no cloud backup in MVP)
- ⚠️ No multi-device sync in MVP

**Future Enhancement**:
- Phase 2: Optional encrypted cloud backup
- Phase 3: Multi-device sync via Supabase

### Alternatives Considered
1. **Hive**: Not encrypted by default
2. **Isar**: Newer, less proven
3. **SQLite + SQLCipher (Selected)**: Industry standard

---

## ADR-010: Supabase Free for Community Data

**Date**: 2026-07-24  
**Status**: ACCEPTED  
**Deciders**: Backend Engineer + Cloud Architect

### Context
Need cloud database for:
- Community reports (crowdsourced data)
- Trust scores (aggregated across users)
- Optional future: Transaction sync

### Decision
**Supabase Free Tier**:
- 500MB PostgreSQL database
- REST API auto-generated
- Row-level security
- Real-time subscriptions

### Consequences
**Positive**:
- ✅ Zero-cost
- ✅ PostgreSQL (production-grade)
- ✅ REST API auto-generated
- ✅ Row-level security built-in
- ✅ Easy upgrade path

**Negative**:
- ⚠️ 500MB limit
- ⚠️ No automated backups on free tier
- ⚠️ Rate limiting on free tier

**Mitigation**:
- Local-first architecture (Supabase optional)
- Minimal data stored (community reports only)
- Graceful degradation when offline

### Alternatives Considered
1. **Firebase**: Requires credit card
2. **MongoDB Atlas Free**: 512MB, less familiar
3. **Supabase (Selected)**: Best PostgreSQL + REST API

---

## ADR-011: Routing Architecture Migration (go_router)

**Date**: 2026-07-24  
**Status**: ACCEPTED  
**Deciders**: Principal Frontend Engineer

### Context
The initial M1 implementation used standard Navigator 1.0 Named Routes (`AppRouter`). Before feature implementation began in M2, a review of routing strategies was required to handle authentication guards, deep linking, nested navigation, and future scalability.

### Decision
Migrate the routing layer to `go_router`.

### Consequences
**Positive**:
- ✅ Declarative routing syntax
- ✅ Built-in redirect logic (essential for Auth Gates)
- ✅ Deep link support out of the box
- ✅ Native nested navigation (for bottom nav bars)
- ✅ Active Google maintenance

**Negative**:
- ⚠️ Adds a dependency to the project.
- ⚠️ Trivial migration cost (as no screens were built yet).

---

## ADR-012: Premium Analysis UI & Explainability Components

**Date**: 2026-07-24  
**Status**: ACCEPTED  
**Deciders**: Principal Frontend Engineer & Design Lead

### Context
For Milestone 6 (Premium AI Analysis Experience), the UI needed to vividly display layered intelligence outputs from the Fraud Engine while maintaining a strict 60fps performance and AMOLED-friendly footprint.

### Decision
- **UPI Payload Parsing**: Standardized on full URI query parsing (via `Uri.tryParse`) extracting all parameters (`pa`, `pn`, `am`, etc.) instead of naive Regex to guarantee interoperability across different bank QR codes.
- **Explainability Surface**: Built independent, decoupled Riverpod-powered UI widgets (`ExplainabilityCard`, `RiskFactorChips`, `ConfidenceMeter`) reading strictly from the `RiskExplanation` payload.
- **Animations**: Selected Flutter's built-in `TweenAnimationBuilder` over complex third-party animation engines (like Rive) to maintain control over performance rendering on lower-end Android devices while achieving the premium "Apple Wallet" vibe.

### Consequences
**Positive**:
- ✅ Zero external dependencies added for animations.
- ✅ Extracted UPI fields immediately available for the ML feature vectors.
- ✅ Strict architectural boundary maintenance (Presentation stays purely reactive).

**Negative**:
- ⚠️ Custom painters and implicit animations required slightly higher UI boilerplate.

- Backend deployment configuration (when implemented)
- CI/CD pipeline specifics (when implemented)
- Testing strategy implementation (when implemented)
- Performance optimization techniques (when implemented)

---

## ADR-013: AnalysisSession as Immutable Aggregate Root

**Date**: 2026-07-24  
**Status**: ACCEPTED

### Context
Multiple features (Dashboard, History, Analysis Replay, future ML) all need access to the same analysis data. Without a single source of truth, data would be scattered across disparate models.

### Decision
Introduce `AnalysisSession` as the immutable aggregate root using `freezed`. All downstream features consume `AnalysisSession` rather than querying raw database tables.

### Consequences
- ✅ Single canonical model for all analysis data.
- ✅ Immutability guarantees data integrity.
- ⚠️ Requires careful serialization for hybrid persistence.

---

## ADR-014: Hybrid Persistence (Relational + JSON)

**Date**: 2026-07-24  
**Status**: ACCEPTED

### Context
`AnalysisSession` contains both frequently queried scalar fields (risk_level, risk_score, created_at) and highly dynamic structures (feature_vector, analysis_trace, confidence_breakdown).

### Decision
Persist scalar fields as indexed relational columns for efficient SQL queries. Persist dynamic structures as JSON text columns for schema flexibility and minimal migrations.

### Consequences
- ✅ Efficient dashboard aggregation queries.
- ✅ No schema migration needed when dynamic structures evolve.
- ⚠️ JSON columns not queryable via SQL WHERE clauses (acceptable tradeoff).

---

## ADR-015: Architecture Freeze after M7

**Date**: 2026-07-24  
**Status**: ACCEPTED

### Context
After M7, the core architecture (entities, repositories, database schema, DI graph) was stable. Further changes risked introducing regressions with diminishing returns.

### Decision
Freeze the architecture. No new entities, aggregates, migrations, database changes, or repository redesigns. Only product features built on top of the existing architecture.

### Consequences
- ✅ Stability and predictability for remaining milestones.
- ✅ Reduced risk of regressions.
- ⚠️ Some features (Device Trust, Community Alerts) cannot display real data until the engine is extended post-demo.

---

## ADR-016: Never Fabricate Intelligence

**Date**: 2026-07-24  
**Status**: ACCEPTED

### Context
Dashboard metrics like Device Trust and Community Alerts are not currently produced by the Fraud Intelligence Engine. Fabricating values would erode user trust.

### Decision
Display "Unavailable" or "No Data Yet" with informational tooltips for any metric not explicitly produced by the existing engine. Never derive, estimate, or fabricate intelligence signals.

### Consequences
- ✅ Preserves user trust and intellectual honesty.
- ⚠️ Some dashboard cards appear incomplete until the engine is extended.

---

**Status**: 16 decisions recorded  
**Last Updated**: 2026-07-25
