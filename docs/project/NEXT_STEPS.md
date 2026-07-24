# Next Steps

> **Current Phase**: Entering Milestone 7 (Dashboard & Core Journey Integration)

## Immediate Actions Required (Next Session)

1. **Review & Approve**: Review the M6 Engineering Review (`docs/review/M6_EngineeringReview.md`).
2. **Begin M7 - Dashboard**:
   - Build main dashboard UI displaying recent transactions and quick actions.
   - Integrate `go_router` paths completely from Dashboard -> Scanner -> Analysis -> Dashboard.
3. **Verify**: Ensure the data flows cleanly from local SQLite across the routing context.

---

## Immediate Next Steps (Now)

### 1. ✅ Documentation Setup (COMPLETE)
- [x] Read all project documentation
- [x] Identify inconsistencies
- [x] Create CleanupReport.md
- [x] Archive superseded documents
- [x] Create implementation tracking files
- [x] Establish AI_Final.md as authoritative

### 2. ✅ Environment Verification (COMPLETE)
- [x] Flutter SDK 3.24+ installed: `flutter --version`
- [x] Dart SDK installed (comes with Flutter)
- [x] Android Studio / Xcode installed (for device testing)
- [x] Git configured: `git --version`
- [x] Code editor configured (VS Code recommended)

### 3. ✅ Begin M1: Project Foundation (COMPLETE)

### 4. ⏳ Begin M2: Local Database & Repository Layer (25 minutes)

**Read First**:
- `docs/planning/Milestones.md` → M2 section
- `docs/architecture/Database.md` → Complete
- `docs/architecture/Frontend.md` → Repository Pattern

**Tasks**:
1. Define database schema SQL
2. Create database helper class
3. Implement domain entities
4. Implement data models
5. Create repository interfaces
6. Implement local repository classes
7. Write repository tests

**Acceptance Criteria**:
- [ ] `flutter pub get` runs without errors
- [ ] App launches successfully
- [ ] Hot reload works
- [ ] Design system constants accessible
- [ ] No console errors

---

## After M1 Completion

### 4. Documentation Updates (Mandatory)
- [ ] Update `IMPLEMENTATION_LOG.md` (M1 section with actual time, issues)
- [ ] Update `PROJECT_STATE.md` (progress 10%, next milestone M2)
- [ ] Update `HANDOFF.md` (session 2 summary)
- [ ] Update `CHANGELOG.md` (version 0.1.0, files created)
- [ ] Update `NEXT_STEPS.md` (this file - M2 preparation)

### 5. Quality Verification
- [ ] Run linter: `flutter analyze`
- [ ] Format code: `dart format .`
- [ ] No hardcoded values
- [ ] No TODO comments in production paths
- [ ] Architecture matches Frontend.md

### 6. Engineering Review
- [ ] Create M1 engineering review document
- [ ] Verify against acceptance criteria
- [ ] Document any deviations from plan
- [ ] Identify risks for M2

### 7. WAIT for Approval
- [ ] Present M1 completion to user
- [ ] Show app launching
- [ ] Explain folder structure
- [ ] Get approval before M2

---

## M2 Preparation (After M1 Approved)

### Read Before Starting M2:
- `docs/planning/Milestones.md` → M2 section
- `docs/architecture/Database.md` → Complete
- `docs/architecture/Frontend.md` → Repository Pattern

### M2 Tasks Preview:
1. Database schema definition
2. SQLite + SQLCipher setup
3. Domain entities (Transaction, RiskAnalysis, User)
4. Data models with JSON serialization
5. Repository interfaces
6. Repository implementations
7. Database migrations
8. Repository unit tests

**Duration**: 25 minutes  
**Dependencies**: M1 complete  
**Risk Level**: Medium (database encryption)

---

## Hour-by-Hour Schedule

### Hour 1: Foundation (After M1 complete)
- ✅ M1: Project Foundation (20 min) (COMPLETE)
- ⏳ M2: Database & Repositories (25 min)
- ⏳ M3: Authentication (start) (15 min of 30 min)

### Hour 2: Core Logic
- ⏳ M3: Authentication (complete) (15 min remaining)
- ⏳ M4: Fraud Detection Engine (35 min)
- ⏳ M6: QR Scanner (start) (10 min of 25 min)

### Hour 3: User Experience
- ⏳ M6: QR Scanner (complete) (15 min remaining)
- ⏳ M7: Analysis Screen (35 min)
- ⏳ M5: Dashboard (10 min of 30 min)

### Hour 4: Enhancement
- ⏳ M5: Dashboard (complete) (20 min remaining)
- ⏳ M8: Transaction History (20 min)
- ⏳ M9: Community Intelligence (30 min) - OPTIONAL
- ⏳ Buffer (10 min)

### Hour 5: Polish
- ⏳ M10: Polish & Demo Prep (30 min)
- ⏳ Final buffer / Dry run (10 min)

---

## Critical Path Tracking

```
COMPLETED: M1, M2, M3, M4, M5
  
NEXT: M6 → M7 → M8 → M10

CURRENT: M6 (Premium AI Analysis Experience)
```

---

## Blockers & Dependencies

### Current Blockers
None (ready to begin)

### Resolved Blockers
- ✅ Documentation structure (resolved by CleanupReport)
- ✅ Architecture ambiguity (resolved by freezing AI_Final.md)
- ✅ M9 priority unclear (resolved: OPTIONAL)

### Upcoming Dependencies
- M2 requires: M1 complete (folder structure, dependencies)
- M3 requires: M2 complete (database for user storage)
- M5 requires: M2 complete (transaction history for feature extraction)
- M6 requires: M3 complete (auth gate)
- M7 requires: M3 complete (navigation)
- M8 requires: M5 + M7 complete (fraud engine + scanner data)
- M9 requires: M7 complete (report option)
- M10 requires: All previous complete

---

## Risk Mitigation

### High-Risk Milestones
1. **M4 (Fraud Engine)**: Most complex logic (35 min)
   - Mitigation: Implement rules iteratively, test each
2. **M6 (QR Scanner)**: Device compatibility issues
   - Mitigation: Test on physical device early, manual entry fallback
3. **M7 (Analysis Screen)**: Animation performance
   - Mitigation: Profile early, use RepaintBoundary

### Time Buffers
- 10 min after M4 (complex logic)
- 10 min before M10 (insurance)
- 10 min at end (final dry run)
- **Total**: 30 min buffer

### Contingency Plans
- If behind schedule: Skip M9 (saves 30 min)
- If severely behind: Simplify M10 animations (saves 10 min)
- If critically behind: Reduce M8 scope (saves 10 min)

---

## Success Criteria

### For M1 (Immediate Next)
- [ ] Flutter project initialized
- [ ] All dependencies configured
- [ ] Folder structure matches Frontend.md
- [ ] Design system constants implemented
- [ ] App launches to blank screen
- [ ] No console errors
- [ ] Hot reload works

### For Demo Day (Final)
- [ ] All critical path milestones complete (M1-M8, M10)
- [ ] Zero crashes on happy path
- [ ] Performance targets met
- [ ] Accessible (WCAG AA)
- [ ] Premium feel achieved
- [ ] Demo data seeded
- [ ] Backend warmed up

---

## Quick Reference Commands

### Flutter Commands
```bash
# Create new project
flutter create sentinelpay_ai

# Install dependencies
flutter pub get

# Run app (debug mode)
flutter run

# Run app (release mode - for testing performance)
flutter run --release

# Analyze code
flutter analyze

# Format code
dart format .

# Clean build
flutter clean

# Check devices
flutter devices
```

### Git Commands
```bash
# Initialize git (if not already)
git init

# Add files
git add .

# Commit
git commit -m "M1: Project foundation complete"

# Push to remote
git push origin main
```

---

## Questions to Consider During M1

1. Should we use `sentinelpay_ai` or `sentinelpay` as project name?
2. What minimum SDK version to set in pubspec.yaml?
3. Should we initialize git during M1 or after?
4. Do we need `.gitignore` modifications for Flutter?

**Recommendations**:
- Project name: `sentinelpay_ai` (matches repository structure)
- Min SDK: `flutter: ">=3.24.0"`
- Git: Initialize during M1 (good practice)
- `.gitignore`: Use Flutter default, add sensitive files

---

**Status**: ✅ READY TO BEGIN M1

**Next Action**: Verify environment, then initialize Flutter project

**Time Estimate**: 20 minutes

**Dependencies**: None (starting point)

**Risk Level**: Low

---

**Last Updated**: 2026-07-24  
**Session**: 1 (Documentation Setup Complete)  
**Next Session**: 2 (M1 Implementation)
