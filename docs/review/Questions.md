# SentinelPay AI — Missing Information Review

Generated: July 24, 2026

---

## CRITICAL — Must Answer Before Planning

### 1. Feature Scope Definition

**Question**: What is the complete feature list for SentinelPay AI?

**Why Critical**: Cannot prioritize MVP vs future roadmap without knowing all intended features.

**Current State**: PRODUCT_CONTEXT mentions QR scanning, risk analysis, explainable AI, community intelligence, but no comprehensive feature list exists.

**Needed**:
- Core MVP features for Demo Day
- Nice-to-have features
- Future roadmap features
- Out-of-scope features

---

### 2. AI Provider Decision

**Question**: How do we resolve the conflict between "Gemini-powered" and "zero-budget" constraints?

**Why Critical**: Gemini Free Tier has severe limitations:
- 15 requests/minute rate limit
- No SLA
- Can be terminated anytime
- Insufficient for production fraud detection requiring <500ms response time

**Current Conflict**:
- PRODUCT_CONTEXT.md specifies "Gemini-powered Explainable AI"
- COST_CONSTRAINTS.md forbids paid AI providers
- AI_ORGANISATION.md demands production-ready architecture

**Options**:
1. Use Gemini Free Tier with explicit "Demo Only" disclaimer
2. Build swappable AI abstraction layer with local LLM fallback (Ollama/llama.cpp)
3. Use rule-based fraud detection + AI enhancement layer
4. Hybrid: Local pattern matching + Gemini for explanations only

**Recommendation Needed**: Which approach aligns with product vision?

---

### 3. Timeline vs Methodology Conflict

**Question**: Should we follow the full 13-phase specification-first methodology or adapt for 5-hour constraint?

**Why Critical**: 
- Full methodology would take 20+ hours of specification alone
- Demo Day is in 5 hours total (spec + implementation)
- Current instructions demand both

**Options**:
1. Full methodology (miss Demo Day deadline)
2. Abbreviated spec for Demo Day, full spec post-demo
3. Focus on 3-5 core screens with full spec depth
4. Spec-first for critical paths only, iterate later

**Recommendation Needed**: What takes priority?

---

### 4. Real UPI Integration vs Mock

**Question**: Will this demo use real UPI APIs or mocked payment flows?

**Why Critical**:
- Real UPI requires NPCI certification, bank partnerships, security audits
- Impossible in 5 hours
- Determines architecture complexity

**Assumption**: Mock UPI with realistic UI/UX flows

**Confirmation Needed**: Is this correct?

---

## HIGH — Strongly Impacts Architecture

### 5. Backend Deployment Strategy

**Question**: Where will the FastAPI backend be deployed for Demo Day?

**Options**:
- Local development (mobile app connects to laptop backend)
- Docker container on local network
- Free cloud hosting (Render, Railway, Fly.io free tiers)
- Self-contained Flutter app with no backend (all logic local)

**Trade-offs**:
- Local: Reliable but not realistic
- Cloud: Realistic but adds deployment complexity + time
- No backend: Simplest but limits AI capabilities

**Current State**: PRODUCT_CONTEXT assumes backend exists, but no deployment plan documented.

---

### 6. Database Strategy

**Question**: How should we handle Supabase's free tier limitations?

**Supabase Free Tier**:
- 500MB database
- 2GB bandwidth/month
- Pauses after 1 week inactivity
- No backups
- No point-in-time recovery

**Conflict**: AI_ORGANISATION demands production-ready database with migrations, policies, indexes.

**Options**:
1. Use Supabase Free with "Demo Only" disclaimer
2. Use local SQLite + Supabase abstraction layer
3. Use Docker Compose PostgreSQL locally
4. Skip backend entirely, use local Flutter storage

**Recommendation Needed**: Which aligns with "production-ready" requirement?

---

### 7. Community Intelligence Feature

**Question**: What is "Community Intelligence" and how does it work?

**Current State**: Mentioned in PRODUCT_CONTEXT but not defined.

**Assumptions**:
- Crowdsourced scam reporting?
- Anonymous fraud pattern sharing?
- Merchant reputation database?

**Needed**:
- Feature definition
- Privacy implications
- Implementation scope for Demo Day

---

### 8. Offline Functionality

**Question**: What should work offline?

**UPI payments require network**, but safety checks could work offline with:
- Locally cached scam patterns
- On-device ML models
- Rule-based risk scoring

**Needed**:
- Offline requirements
- Sync strategy
- Cache invalidation policy

---

## MEDIUM — Impacts UX/UI Design

### 9. Onboarding Flow

**Question**: What does first-launch onboarding include?

**Options**:
- Skip (assume user setup complete)
- Permissions requests (camera for QR, notifications)
- Education about how SentinelPay works
- Connecting bank account (mocked)
- Setting up PIN/biometric

**Needed**: Onboarding screens specification

---

### 10. Error Recovery Flows

**Question**: What happens when AI fails to analyze a transaction?

**Scenarios**:
- AI timeout (>3 seconds)
- AI returns low confidence (<50%)
- Network failure during analysis
- Gemini rate limit exceeded

**Options**:
- Allow payment with warning
- Block payment with error message
- Fall back to rule-based check
- Queue for manual review (unrealistic for demo)

**Needed**: Error handling philosophy

---

### 11. Dark Mode Strategy

**Question**: Should we build Light + Dark mode or Dark Mode only?

**DESIGN_INSPIRATION.md** says "Dark Mode first" but doesn't clarify if light mode is required.

**Timeline Impact**:
- Dark only: 50% less design system work
- Both: Doubles theming effort

**Recommendation**: Dark mode only for Demo Day, light mode post-demo

---

## LOW — Nice to Know

### 12. Analytics & Monitoring

**Question**: What analytics should be tracked?

**Options**:
- None (demo only)
- Crash reporting (Sentry free tier)
- Usage analytics (Mixpanel free tier)
- Custom event tracking

**Current State**: AI_ORGANISATION demands monitoring/logging, but no specification exists.

---

### 13. Accessibility Testing

**Question**: How will WCAG AA compliance be validated?

**Options**:
- Manual screen reader testing
- Automated Flutter semantics testing
- Skip for demo, document for future

**Current State**: DESIGN_INSPIRATION demands WCAG AA but no testing plan exists.

---

### 14. Performance Benchmarks

**Question**: What are the target performance metrics?

**Examples**:
- Transaction analysis: <500ms
- Screen navigation: <150ms
- AI explanation generation: <2s
- App cold start: <3s

**Current State**: No performance requirements documented.

---

## Summary

**Critical Questions**: 4 (must answer before planning)  
**High Priority**: 4 (strongly impacts architecture)  
**Medium Priority**: 3 (impacts UX/UI)  
**Low Priority**: 3 (nice to know)

**Recommended Next Step**: Answer critical questions, then proceed to architecture freeze for core MVP features only (3-5 screens), deferring full 13-phase methodology until post-demo.

---

## Proposed Pragmatic Approach

Given the 5-hour constraint and "launch-ready feel" requirement:

### Phase 1: Rapid MVP Specification (60 minutes)
- Define 3-5 core screens only
- Specify API contracts for those screens
- Design system essentials only (colors, typography, 5 core components)
- Security model for demo
- AI prompt architecture

### Phase 2: Implementation (3 hours)
- Screen-by-screen implementation
- Test after each screen
- Refactor continuously

### Phase 3: Polish & Demo Prep (60 minutes)
- Animations
- Loading states
- Error handling
- Demo script
- Video recording

### Post-Demo: Full Specification
- Complete 13-phase methodology
- Production hardening
- Scalability architecture
- Full test coverage

**This approach satisfies**:
- ✅ "Launch-ready feel" (polish over quantity)
- ✅ 5-hour constraint
- ✅ Production-quality code
- ✅ Specification-first for core features
- ⚠️ Defers full methodology to post-demo

**Does this approach align with your vision?**
