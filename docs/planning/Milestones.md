# SentinelPay AI — Implementation Milestones

Version: 1.0  
Status: APPROVED  
Date: July 24, 2026

---

## Overview

Implementation broken into 10 production-quality milestones optimized for Demo Day delivery.

**Total Estimated Time**: 4.5 hours (leaves 30min buffer)

**Strategy**: Foundation-first, then vertical slices of features

---

## Milestone 1: Project Foundation

**Duration**: 20 minutes  
**Priority**: CRITICAL  
**Risk Level**: Low

### Purpose
Set up project structure, dependencies, and core architecture skeleton.

### Deliverables
1. Flutter project initialization
2. All dependencies configured (pubspec.yaml)
3. Project folder structure (features/, core/, shared/)
4. Design system constants (colors, typography, spacing)
5. Basic theme configuration
6. Navigation router skeleton
7. Environment configuration (.env setup)

### Dependencies
- None (starting point)

### Acceptance Criteria
- [ ] `flutter pub get` runs without errors
- [ ] App launches to blank screen
- [ ] Hot reload works
- [ ] Design system constants accessible throughout app

### Testing Strategy
- Manual: App launches
- Build check: No compilation errors

### Implementation Order
1. Create Flutter project
2. Add all pubspec dependencies
3. Create folder structure
4. Implement design system (colors, typography)
5. Configure theme
6. Set up router skeleton

### Estimated Complexity: Low

---

## Milestone 2: Local Database & Repository Layer

**Duration**: 25 minutes  
**Priority**: CRITICAL  
**Risk Level**: Medium

### Purpose
Implement local SQLite database with encryption, repository pattern, and data models.

### Deliverables
1. SQLite database initialization with SQL Cipher
2. Database schema (users, transactions, risk_analyses, trust_score_cache, community_reports_queue)
3. Repository interfaces (TransactionRepository, CommunityRepository, AuthRepository)
4. Repository implementations (local data sources)
5. Domain entities (Transaction, RiskAnalysis, User)
6. Data models with JSON serialization
7. Basic database migrations

### Dependencies
- Milestone 1 (project structure)

### Acceptance Criteria
- [ ] Database creates successfully on first launch
- [ ] Transactions can be saved and retrieved
- [ ] Data persists across app restarts
- [ ] Database is encrypted (verify with file inspection)
- [ ] Repository pattern isolates data layer

### Testing Strategy
- Unit tests for repositories
- Integration tests for database CRUD operations

### Implementation Order
1. Define database schema SQL
2. Create database helper class
3. Implement domain entities
4. Implement data models
5. Create repository interfaces
6. Implement local repository classes
7. Write repository tests

### Estimated Complexity: Medium

---

## Milestone 3: Authentication & Onboarding

**Duration**: 30 minutes  
**Priority**: CRITICAL  
**Risk Level**: Medium

### Purpose
Implement biometric/PIN authentication and onboarding flow.

### Deliverables
1. Splash screen with app initialization
2. Onboarding screens (Welcome, Interactive Demo, Biometric Setup)
3. Biometric authentication service
4. PIN authentication service
5. Secure storage for credentials
6. Device ID generation and registration
7. Auth state management (Riverpod)

### Dependencies
- Milestone 2 (database for user storage)

### Acceptance Criteria
- [ ] First launch shows onboarding
- [ ] Biometric setup works on supported devices
- [ ] PIN setup works as fallback
- [ ] Subsequent launches require auth
- [ ] Auth state persists correctly
- [ ] Interactive demo QR scan flows (mock)

### Testing Strategy
- Widget tests for onboarding screens
- Unit tests for auth services
- Manual testing on physical device for biometrics

### Implementation Order
1. Splash screen
2. Auth state provider
3. Biometric service
4. PIN service
5. Onboarding welcome screen
6. Interactive demo screen (mock QR analysis)
7. Biometric/PIN setup screens
8. Auth gate (requires auth to access app)

### Estimated Complexity: Medium

---

## Milestone 4: Fraud Detection Engine

**Duration**: 35 minutes  
**Priority**: CRITICAL  
**Risk Level**: High

### Purpose
Implement rule-based fraud detection with feature extraction and explanation generation.

### Deliverables
1. Feature extractor service
2. Fraud detection rule engine
3. Rule definitions (6 core rules)
4. Risk score calculator
5. Risk level mapper
6. Explanation engine with templates
7. RiskAnalysis domain model
8. Use case: AnalyzeTransactionUseCase

### Dependencies
- Milestone 2 (repositories for transaction history)

### Acceptance Criteria
- [ ] Feature extraction completes in <50ms
- [ ] Rule evaluation completes in <50ms
- [ ] Risk scores map correctly to risk levels
- [ ] Explanations are user-friendly
- [ ] All 6 rules tested individually
- [ ] Complex scenarios (multiple rules) tested

### Testing Strategy
- Unit tests for each rule
- Unit tests for feature extraction
- Integration tests for full analysis pipeline
- Performance tests (latency <300ms total)

### Implementation Order
1. Define FeatureVector model
2. Implement FeatureExtractor
3. Define FraudRule class
4. Implement FraudDetectionEngine with 6 rules
5. Implement risk level mapping
6. Create explanation templates
7. Implement ExplanationEngine
8. Implement AnalyzeTransactionUseCase
9. Write comprehensive tests

### Estimated Complexity: High

---

## Milestone 5: Dashboard & Navigation

**Duration**: 30 minutes  
**Priority**: HIGH  
**Risk Level**: Low

### Purpose
Create main dashboard with statistics, recent transactions, and navigation.

### Deliverables
1. Dashboard screen with stats cards
2. Recent transactions list
3. Quick actions (Scan QR, View History)
4. Navigation bar (Dashboard, History, Settings)
5. Empty states for first-time users
6. Pull-to-refresh
7. Dashboard state management

### Dependencies
- Milestone 3 (auth gates dashboard)
- Milestone 4 (displays risk analyses)

### Acceptance Criteria
- [ ] Dashboard loads in <200ms
- [ ] Stats display correctly (total transactions, avg risk score)
- [ ] Recent transactions list scrolls smoothly (60 FPS)
- [ ] Empty state shows when no transactions
- [ ] Pull-to-refresh works
- [ ] Navigation to other screens works

### Testing Strategy
- Widget tests for dashboard components
- Golden tests for UI consistency
- Performance profiling for scroll performance

### Implementation Order
1. Dashboard layout
2. Stats cards widgets
3. Transaction list widget
4. Dashboard provider (Riverpod)
5. Empty state widget
6. Pull-to-refresh
7. Bottom navigation bar
8. Navigation integration

### Estimated Complexity: Low

---

## Milestone 6: QR Scanner

**Duration**: 25 minutes  
**Priority**: CRITICAL  
**Risk Level**: Medium

### Purpose
Implement QR code scanner with UPI data extraction.

### Deliverables
1. QR scanner screen with camera preview
2. QR code detection and parsing
3. UPI data extraction (upi://pay?pa=...&pn=...&am=...)
4. Manual UPI ID entry fallback
5. Flashlight toggle
6. Camera permission handling
7. Scanner state management

### Dependencies
- Milestone 3 (navigation from dashboard)

### Acceptance Criteria
- [ ] Camera initializes in <500ms
- [ ] QR codes detected in real-time
- [ ] UPI data parsed correctly
- [ ] Manual entry works when QR fails
- [ ] Flashlight toggle works
- [ ] Permissions handled gracefully
- [ ] Scanner closes cleanly

### Testing Strategy
- Integration tests with mock QR codes
- Manual testing with real QR codes
- Error case testing (permissions denied, low light)

### Implementation Order
1. QR scanner screen layout
2. Camera initialization
3. QR detection integration
4. UPI data parser
5. Manual entry form
6. Flashlight controls
7. Permission handling
8. State management

### Estimated Complexity: Medium

---

## Milestone 7: Transaction Analysis Screen

**Duration**: 35 minutes  
**Priority**: CRITICAL  
**Risk Level**: Medium

### Purpose
Display AI risk analysis with explainable results and user decision flow.

### Deliverables
1. Analysis screen with risk indicator
2. Risk visualization (color, icon, level)
3. Explanation summary
4. Expandable detailed factors
5. Confidence indicator
6. Proceed/Cancel actions
7. Loading state during analysis
8. Animation transitions

### Dependencies
- Milestone 4 (fraud engine)
- Milestone 6 (QR scanner provides transaction data)

### Acceptance Criteria
- [ ] Analysis completes in <300ms
- [ ] Risk indicator displays correctly for all 5 levels
- [ ] Explanation is user-friendly
- [ ] Expand/collapse details works smoothly
- [ ] Proceed saves transaction to history
- [ ] Cancel shows community report option
- [ ] Loading animation is smooth
- [ ] Transitions are <250ms

### Testing Strategy
- Widget tests for all risk levels
- Golden tests for UI consistency
- Integration tests for full flow
- Performance tests for analysis latency

### Implementation Order
1. Analysis screen layout
2. Risk indicator component
3. Explanation summary widget
4. Expandable details widget
5. Action buttons
6. Loading overlay
7. Analysis provider
8. Navigation integration
9. Animation polishing

### Estimated Complexity: Medium

---

## Milestone 8: Transaction History

**Duration**: 20 minutes  
**Priority**: HIGH  
**Risk Level**: Low

### Purpose
Display paginated transaction history with filtering and search.

### Deliverables
1. History screen with transaction list
2. Transaction cards with risk indicators
3. Filter by risk level
4. Search by merchant name
5. Pull-to-refresh
6. Pagination (load more)
7. Empty state
8. Transaction detail view

### Dependencies
- Milestone 2 (database with transactions)
- Milestone 5 (navigation from dashboard)

### Acceptance Criteria
- [ ] History loads in <200ms
- [ ] List scrolls at 60 FPS
- [ ] Filtering works correctly
- [ ] Search returns relevant results
- [ ] Empty state shows when no transactions
- [ ] Pagination loads more transactions
- [ ] Transaction detail shows full analysis

### Testing Strategy
- Widget tests for list and filters
- Unit tests for search/filter logic
- Performance tests for large lists

### Implementation Order
1. History screen layout
2. Transaction list view
3. Filter controls
4. Search bar
5. History provider
6. Transaction detail screen
7. Empty state
8. Pagination logic

### Estimated Complexity: Low

---

## Milestone 9: Community Intelligence & Settings

**Duration**: 30 minutes  
**Priority**: MEDIUM  
**Risk Level**: Medium

### Purpose
Implement community reporting, trust scores, and app settings.

### Deliverables
1. Community report submission form
2. Trust score display in analysis
3. Backend API integration (FastAPI)
4. Settings screen (theme, about, privacy)
5. Offline report queue with sync
6. Trust score caching
7. Rate limiting
8. API error handling

### Dependencies
- Milestone 7 (community report option after cancel)

### Acceptance Criteria
- [ ] Community reports submit successfully
- [ ] Trust scores fetch from API with cache
- [ ] Offline reports queue and sync later
- [ ] Settings screen accessible
- [ ] API errors handled gracefully
- [ ] Rate limiting prevents abuse
- [ ] Cache reduces API calls

### Testing Strategy
- Integration tests for API calls
- Unit tests for cache logic
- Manual testing with backend
- Error scenario testing (no network, API down)

### Implementation Order
1. Backend FastAPI setup
2. API client (Dio)
3. Community report form
4. Report submission logic
5. Trust score API integration
6. Caching layer
7. Offline sync queue
8. Settings screen
9. API error handling

### Estimated Complexity: Medium

---

## Milestone 10: Polish & Demo Preparation

**Duration**: 30 minutes  
**Priority**: CRITICAL  
**Risk Level**: Low

### Purpose
Final polish, animations, demo data, and presentation readiness.

### Deliverables
1. All animations at 60 FPS
2. Loading states polished
3. Error states polished
4. Empty states polished
5. Demo data seeded (transactions, community reports)
6. Demo script prepared
7. Backend warmup script
8. Performance optimizations
9. Accessibility audit
10. Final testing on physical device

### Dependencies
- All previous milestones

### Acceptance Criteria
- [ ] All transitions <250ms
- [ ] Animations smooth at 60 FPS
- [ ] No console errors or warnings
- [ ] Demo data realistic and compelling
- [ ] Backend stays warm during demo
- [ ] App feels premium and polished
- [ ] All accessibility labels present
- [ ] Physical device testing passed

### Testing Strategy
- Manual testing of complete user flow
- Performance profiling
- Accessibility testing with screen reader
- Demo dry run

### Implementation Order
1. Seed demo data
2. Polish all animations
3. Review all loading/error/empty states
4. Backend warmup script
5. Performance optimization pass
6. Accessibility labels
7. Final device testing
8. Demo script
9. Dry run

### Estimated Complexity: Low

---

## Risk Mitigation

| Milestone | Risk | Mitigation |
|-----------|------|------------|
| M2 | Database encryption complexity | Start simple, add encryption incrementally |
| M4 | Fraud engine complexity | Build rules iteratively, test each |
| M6 | QR scanner device compatibility | Test early on physical device, have manual entry fallback |
| M7 | Animation performance | Profile early, use RepaintBoundary |
| M9 | Backend cold start | Warmup script, graceful degradation |

---

## Dependencies Graph

```
M1 (Foundation)
  ↓
M2 (Database) ──→ M4 (Fraud Engine)
  ↓                     ↓
M3 (Auth) ──→ M5 (Dashboard) ──→ M8 (History)
                  ↓
              M6 (Scanner) ──→ M7 (Analysis) ──→ M9 (Community)
                                                      ↓
                                                  M10 (Polish)
```

---

## Implementation Strategy

### Day-of-Demo Schedule

**Hour 1**: Milestones 1-2 (Foundation + Database)  
**Hour 2**: Milestones 3-4 (Auth + Fraud Engine)  
**Hour 3**: Milestones 5-6 (Dashboard + Scanner)  
**Hour 4**: Milestones 7-8 (Analysis + History)  
**Hour 5 (first 30min)**: Milestone 9 (Community)  
**Hour 5 (last 30min)**: Milestone 10 (Polish)

### Critical Path

M1 → M2 → M3 → M4 → M6 → M7 → M10

**Stretch Goals** (if ahead of schedule):
- M9 Community features (can be skipped if time-constrained)
- Advanced animations
- Additional rule refinement

**Must-Have for Demo**:
- M1-M8 (core functionality)
- M10 (polish)

---

## Success Metrics

- [ ] All critical path milestones complete
- [ ] Zero crashes on happy path
- [ ] Performance targets met (<300ms analysis, 60 FPS)
- [ ] Accessible (WCAG AA)
- [ ] Premium feel (animations, polish)
- [ ] Demo-ready (seeded data, backend warm)

**Status**: ✅ APPROVED FOR IMPLEMENTATION
