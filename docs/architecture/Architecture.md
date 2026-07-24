# SentinelPay AI — System Architecture

Version: 1.0  
Status: FROZEN  
Date: July 24, 2026

---

## Architecture Overview

SentinelPay AI is a **local-first, privacy-preserving, AI-native** UPI fraud prevention platform built on a modular, production-ready architecture.

### Core Principles

1. **Local-First**: All critical functionality works offline
2. **Privacy-First**: Sensitive data stays on device
3. **Explainability-First**: Every decision is transparent
4. **Performance-First**: <300ms risk analysis, 60 FPS UI
5. **Production-Ready**: Clean architecture, swappable components, testable

---

## High-Level Architecture

```
┌─────────────────────────────────────────────────────────┐
│                    Flutter Mobile App                    │
│  ┌───────────────────────────────────────────────────┐  │
│  │          Presentation Layer (Widgets)             │  │
│  └───────────────────────────────────────────────────┘  │
│                          ↓                               │
│  ┌───────────────────────────────────────────────────┐  │
│  │    State Management (Riverpod Providers)          │  │
│  └───────────────────────────────────────────────────┘  │
│                          ↓                               │
│  ┌───────────────────────────────────────────────────┐  │
│  │         Business Logic (Use Cases)                │  │
│  └───────────────────────────────────────────────────┘  │
│                          ↓                               │
│  ┌────────────┬───────────────┬───────────────────────┐ │
│  │ Repository │  Fraud Engine │  Explanation Engine   │ │
│  │ Interface  │   (Rules)     │   (Templates)         │ │
│  └────────────┴───────────────┴───────────────────────┘ │
│         ↓              ↓                    ↓            │
│  ┌────────────┬───────────────┬───────────────────────┐ │
│  │   Local    │   Feature     │   Community           │ │
│  │   SQLite   │   Extractor   │   Cache               │ │
│  └────────────┴───────────────┴───────────────────────┘ │
└─────────────────────────────────────────────────────────┘
                           ↕ (Optional)
┌─────────────────────────────────────────────────────────┐
│                  FastAPI Backend (Render)                │
│  ┌───────────────────────────────────────────────────┐  │
│  │              Community API                        │  │
│  │     /api/v1/community/report                      │  │
│  │     /api/v1/community/trust-score                │  │
│  │     /api/v1/health                                │  │
│  └───────────────────────────────────────────────────┘  │
│                          ↓                               │
│  ┌───────────────────────────────────────────────────┐  │
│  │           Supabase PostgreSQL                     │  │
│  │         (Community Reports, Trust Scores)         │  │
│  └───────────────────────────────────────────────────┘  │
└─────────────────────────────────────────────────────────┘
```

---

## Module Boundaries

### 1. Presentation Layer
- **Responsibility**: UI rendering, user interaction, navigation
- **Technology**: Flutter widgets, Material 3 components
- **Dependencies**: State management layer only
- **Rules**: No business logic, no direct data access

### 2. State Management Layer
- **Responsibility**: State distribution, reactive updates
- **Technology**: Riverpod providers
- **Dependencies**: Use cases
- **Rules**: Stateless where possible, minimal state retention

### 3. Business Logic Layer (Use Cases)
- **Responsibility**: Orchestrate domain operations
- **Technology**: Pure Dart classes
- **Dependencies**: Repositories, engines
- **Examples**:
  - `AnalyzeTransactionUseCase`
  - `SubmitCommunityReportUseCase`
  - `AuthenticateUserUseCase`

### 4. Domain Layer
- **Responsibility**: Core business entities and rules
- **Technology**: Pure Dart classes (no Flutter dependencies)
- **Entities**:
  - `Transaction`
  - `RiskAnalysis`
  - `CommunityReport`
  - `Merchant`
  - `User`

### 5. Data Layer
- **Responsibility**: Data persistence, external communication
- **Technology**: SQLite (sqflite), HTTP client (dio), Supabase SDK
- **Components**:
  - Local repository implementations
  - Remote repository implementations
  - Repository interface (contract)

### 6. Fraud Detection Engine
- **Responsibility**: Risk scoring, fraud pattern detection
- **Technology**: Rule-based system (MVP), ML-ready interface
- **Rules**: Swappable, testable, explainable

### 7. Explanation Engine
- **Responsibility**: Generate user-friendly explanations
- **Technology**: Template-based (MVP), LLM-ready interface
- **Rules**: No business logic dependency on LLM

---

## Technology Stack

### Mobile App
| Component | Technology | Version | License | Justification |
|-----------|-----------|---------|---------|---------------|
| Framework | Flutter | 3.24+ | BSD-3 | Cross-platform, 60 FPS, mature ecosystem |
| Language | Dart | 3.5+ | BSD-3 | Type-safe, null-safe, excellent tooling |
| State Management | Riverpod | 2.5+ | MIT | Compile-safe, testable, DevTools support |
| Local Database | sqflite | 2.3+ | MIT | Reliable SQLite wrapper, encryption support |
| HTTP Client | dio | 5.4+ | MIT | Interceptors, retries, certificate pinning |
| QR Scanner | mobile_scanner | 5.0+ | BSD-3 | Fast, hardware-accelerated |
| Biometrics | local_auth | 2.2+ | BSD-3 | Platform biometric integration |
| Secure Storage | flutter_secure_storage | 9.2+ | BSD-3 | Keychain/Keystore encryption |

### Backend
| Component | Technology | Version | License | Justification |
|-----------|-----------|---------|---------|---------------|
| Framework | FastAPI | 0.115+ | MIT | Async, fast, auto-documentation, Python ML ecosystem |
| Language | Python | 3.12+ | PSF | Industry standard for ML/data science |
| Database | PostgreSQL | 16+ | PostgreSQL | Production-ready, feature-rich, free |
| ORM | SQLAlchemy | 2.0+ | MIT | Type-safe, async support, migrations |
| Validation | Pydantic | 2.9+ | MIT | Type validation, JSON schema |
| ASGI Server | Uvicorn | 0.30+ | BSD-3 | High-performance async server |

### Infrastructure
| Component | Technology | Cost | Limitation | Justification |
|-----------|-----------|------|------------|---------------|
| Backend Hosting | Render Free | ₹0 | 750 hrs/month, cold starts | Easy deployment, zero cost |
| Database | Supabase Free | ₹0 | 500MB, 2GB bandwidth/month | PostgreSQL with REST API |
| Version Control | GitHub | ₹0 | Unlimited public repos | Industry standard |
| CI/CD | GitHub Actions | ₹0 | 2000 mins/month | Integrated with GitHub |
| Local Dev | Docker Compose | ₹0 | None | Reproducible environments |

### Development Tools
| Tool | Purpose | Cost |
|------|---------|------|
| VS Code | IDE | Free |
| Flutter DevTools | Performance profiling | Free |
| Postman | API testing | Free |
| DBeaver | Database management | Free |

---

## Data Flow

### Transaction Risk Analysis Flow (Primary Use Case)

```
1. User scans QR code
   ↓
2. QR decoded → Extract UPI ID, merchant, amount
   ↓
3. Feature Extractor generates feature vector:
   - amount_normalized (vs user average)
   - time_of_day (0-23)
   - day_of_week (0-6)
   - is_new_merchant (boolean)
   - community_trust_score (0-100, cached or API call)
   - payment_velocity (count in last 60 minutes)
   ↓
4. Fraud Engine applies rules:
   Rule 1: amount > ₹50,000 → +30 risk
   Rule 2: time between 2-4 AM → +10 risk
   Rule 3: new merchant → +15 risk
   Rule 4: community_trust_score < 30 → +25 risk
   Rule 5: payment_velocity > 3 → +20 risk
   → Total Risk Score: 0-100
   ↓
5. Risk Score → Risk Level mapping:
   0-20: Safe
   20-40: Low Risk
   40-70: Medium Risk
   70-90: High Risk
   90-100: Critical Risk
   ↓
6. Explanation Engine generates explanation:
   - Top 3 contributing factors
   - User-friendly templates
   ↓
7. Present to user:
   - Risk indicator (color + icon + text)
   - One-sentence summary
   - Expandable details
   ↓
8. User decision: Proceed or Cancel
   ↓
9. If Proceed: Log transaction to local DB
   If Cancel: Optionally submit community report
```

---

## Security Architecture

### Authentication Flow

```
First Launch:
1. Generate unique device_id (UUID)
2. Store in secure storage (Keychain/Keystore)
3. User sets up biometric or 6-digit PIN
4. Device registration: POST /api/v1/auth/register
   Body: { device_id, device_info, public_key }
   Response: { jwt_token, refresh_token }
5. Store tokens in secure storage


Subsequent Launches:
1. User authenticates (biometric/PIN)
2. Verify locally (no network required)
3. App unlocked

API Calls:
1. Include JWT in Authorization header
2. Backend validates JWT signature
3. Rate limiting: 100 req/min per device
```

### Data Encryption

| Data Type | Storage | Encryption |
|-----------|---------|------------|
| Device ID | Secure Storage | Keychain/Keystore (OS-level) |
| JWT Tokens | Secure Storage | Keychain/Keystore (OS-level) |
| Transaction History | SQLite | SQLCipher (AES-256) |
| User Settings | SQLite | SQLCipher (AES-256) |
| Biometric/PIN | OS Biometric API | OS-level secure enclave |

### API Security

1. **HTTPS Only**: TLS 1.3, certificate pinning (Render + Supabase)
2. **JWT Authentication**: HS256 signing, 30-day expiry
3. **Rate Limiting**: Token bucket (100/min, 1000/hour per device)
4. **Input Validation**: Pydantic schemas, SQL injection prevention
5. **CORS**: Restrict to mobile app origin
6. **No PII Logging**: Device IDs only, no transaction details

---

## Performance Requirements

| Metric | Target | Acceptable | Measurement |
|--------|--------|------------|-------------|
| Cold Start | <2.0s | <2.5s | Time to Dashboard |
| Screen Navigation | <150ms | <200ms | Route transition |
| Risk Analysis | <200ms | <300ms | Feature extraction + rules |
| QR Decode | <300ms | <500ms | Camera capture to parse |
| Animation Frame Rate | 60 FPS | 55 FPS | DevTools profiler |
| Community API Call | <500ms | <1000ms | Round-trip time |
| Database Query | <50ms | <100ms | Local SQLite read/write |


---

## Scalability Strategy

### MVP (Demo Day)
- Single mobile instance
- Stateless backend (horizontal scalability ready)
- Supabase Free (500MB)
- No caching layer
- No load balancing

### Phase 2 (Post-Demo, <1000 users)
- Same architecture
- Upgrade to Supabase Pro (8GB, $25/month)
- Add Redis caching (Upstash Free, 10K requests/day)
- Monitoring: Sentry Free (5K events/month)

### Phase 3 (Production, <100K users)
- Multi-region deployment (Render)
- CDN for static assets (Cloudflare Free)
- Database read replicas (Supabase)
- Redis cluster (Upstash Pro)
- ML model on separate inference service

### Phase 4 (Scale, 100K+ users)
- Kubernetes cluster
- Managed PostgreSQL (AWS RDS / GCP CloudSQL)
- Dedicated ML inference cluster
- Real-time fraud detection pipeline
- Data lake for analytics (S3 + Athena)

---

## Dependency Graph

```
Presentation Layer
    ↓ depends on
State Management (Riverpod)
    ↓ depends on
Use Cases (Business Logic)
    ↓ depends on
Repository Interfaces (Contracts)
    ↑ implemented by
Data Layer (SQLite, HTTP, Supabase)

Fraud Engine ← Feature Extractor
    ↓ produces
Risk Analysis
    ↓ consumed by
Explanation Engine
    ↓ produces
User-Friendly Explanation
```

**Key Principle**: High-level modules do not depend on low-level modules. Both depend on abstractions.

---

## Error Handling Strategy


### Error Categories

1. **Network Errors** (API timeout, no internet)
   - Fallback: Local-only mode
   - UI: "Using offline mode"
   - No transaction blocking

2. **Database Errors** (SQLite corruption, disk full)
   - Fallback: In-memory storage (session only)
   - UI: "Using temporary storage"
   - Log error for debugging

3. **Biometric Errors** (sensor failure, not enrolled)
   - Fallback: PIN authentication
   - UI: "Use PIN instead"
   - Clear error message

4. **QR Scanner Errors** (camera permission denied, low light)
   - Fallback: Manual UPI ID entry
   - UI: "Enter UPI ID manually"
   - Flashlight toggle option

5. **Fraud Engine Errors** (rule execution failure)
   - Fallback: Conservative default (Medium Risk)
   - UI: "Analysis incomplete, proceed with caution"
   - Log error for investigation

### Error Recovery

- **Retry Logic**: Exponential backoff (1s, 2s, 4s) for network calls
- **Circuit Breaker**: After 3 consecutive failures, use local-only mode for 5 minutes
- **Graceful Degradation**: Never block critical user flows
- **User Communication**: Calm, actionable error messages

---

## Testing Strategy

| Test Type | Coverage Target | Tools | Frequency |
|-----------|----------------|-------|-----------|
| Unit Tests | >80% | flutter_test, mockito | Every commit |
| Widget Tests | Critical paths | flutter_test | Every PR |
| Integration Tests | Key flows | integration_test | Before demo |
| Performance Tests | Target metrics | DevTools | Weekly |
| Accessibility Tests | WCAG AA | Semantics debugger | Before demo |
| API Tests | All endpoints | pytest | Every commit |


### Test Pyramid

```
        /\
       /  \  E2E Tests (10%)
      /────\
     /      \ Integration Tests (20%)
    /────────\
   /          \ Unit Tests (70%)
  /────────────\
```

---

## Monitoring & Observability (Post-Demo)

### Application Metrics
- Screen view tracking
- Feature usage
- Risk score distribution
- User decision patterns (proceed vs cancel)

### Performance Metrics
- Cold start time
- Screen navigation latency
- API response times
- QR decode performance

### Error Metrics
- Crash rate
- Network error frequency
- Biometric failure rate
- Database error rate

### Business Metrics
- Daily active users
- Transactions analyzed per day
- Community reports submitted
- Average risk score

**MVP**: No external monitoring. Local logging only.

---

## Architecture Decision Records (ADRs)

### ADR-001: Local-First Architecture

**Decision**: Core fraud detection runs on-device, not via API

**Rationale**:
- ✅ Faster (<300ms without network latency)
- ✅ Privacy (sensitive transaction data stays local)
- ✅ Offline capability
- ✅ Lower backend costs
- ✅ Better user experience

**Trade-offs**:
- ⚠️ Model updates require app update
- ⚠️ Cannot leverage server-side GPU for complex ML

**Status**: Accepted

---

### ADR-002: Rule-Based MVP, ML-Ready Architecture

**Decision**: Start with rule-based fraud detection, design for ML future

**Rationale**:
- ✅ No labeled training data available
- ✅ Rules are explainable by design
- ✅ Faster to implement for demo
- ✅ Zero-cost (no ML infrastructure)
- ✅ Architecture supports swapping to ML model post-demo

**Trade-offs**:
- ⚠️ Lower accuracy than trained ML model
- ⚠️ Requires manual rule tuning

**Migration Path**: Collect transaction data + user feedback → Train LightGBM model → Replace rule engine

**Status**: Accepted

---

### ADR-003: Riverpod Over Bloc

**Decision**: Use Riverpod for state management

**Rationale**:
- ✅ Compile-time safety (Bloc is runtime)
- ✅ Less boilerplate than Bloc
- ✅ Excellent DevTools support
- ✅ Easier testing (no stream complexity)
- ✅ Growing ecosystem

**Trade-offs**:
- ⚠️ Newer than Bloc (smaller community)

**Status**: Accepted

---

### ADR-004: SQLite + Supabase Hybrid Storage

**Decision**: Device SQLite is primary, Supabase is optional sync layer

**Rationale**:
- ✅ Not dependent on Supabase availability
- ✅ Faster local queries
- ✅ No storage quota concerns
- ✅ Privacy-preserving (transactions stay local)
- ✅ Offline-first

**Trade-offs**:
- ⚠️ No cross-device sync in MVP
- ⚠️ Community data requires network

**Status**: Accepted

---

### ADR-005: Dark Mode Only for MVP

**Decision**: Implement dark mode only, light mode post-demo

**Rationale**:
- ✅ Reduces design system work by 40%
- ✅ AMOLED battery savings
- ✅ Premium aesthetic
- ✅ Fintech apps often default to dark (Revolut, etc.)

**Trade-offs**:
- ⚠️ Some users prefer light mode

**Status**: Accepted

---

### ADR-006: Template-Based Explanations Over LLM

**Decision**: Use template-based explanations, LLM optional enhancement

**Rationale**:
- ✅ Zero cost
- ✅ Deterministic (no hallucinations)
- ✅ Fast (<10ms)
- ✅ Offline-capable
- ✅ Quality-controlled
- ✅ Business logic not dependent on LLM availability

**Trade-offs**:
- ⚠️ Less natural language variability

**Status**: Accepted

---

## Open Questions (To Resolve During Implementation)

1. **Biometric Timeout**: How long before re-authentication required? (Recommendation: 5 minutes foreground, immediate background)

2. **Transaction History Retention**: How long to keep local history? (Recommendation: 90 days, then archive)

3. **Community Report Moderation**: Manual or automated? (Recommendation: Manual post-demo, automated abuse detection)

4. **QR Scanner Continuous vs Single Shot**: Continuous scanning or tap-to-capture? (Recommendation: Continuous for UX)

5. **Haptic Feedback Pattern**: When to use haptics? (Recommendation: High/Critical risk only, success confirmations)

---

## Migration Paths

### From MVP to Production

1. **AI Model**: Rule-based → LightGBM → Deep Learning
2. **Backend**: Render Free → Render Paid → Self-hosted Kubernetes
3. **Database**: Supabase Free → Supabase Pro → Managed PostgreSQL
4. **Caching**: None → Redis (Upstash) → Redis Cluster
5. **Monitoring**: Local logs → Sentry Free → Sentry + DataDog
6. **Testing**: Manual → Automated CI/CD → E2E + Performance

### AI Evolution Path

```
MVP: Rule-Based Engine
    ↓ (Collect 10K+ labeled transactions)
Phase 2: Supervised ML (LightGBM)
    ↓ (Collect 100K+ transactions)
Phase 3: Deep Learning (TensorFlow)
    ↓ (Real-time learning pipeline)
Phase 4: Ensemble (Rules + ML + Behavioral)
    ↓ (Graph-based fraud detection)
Phase 5: Network Analysis (Social graph, merchant networks)
```

---

## Architecture Quality Attributes

| Attribute | Priority | Status | Evidence |
|-----------|----------|--------|----------|
| Maintainability | High | ✅ | Clean architecture, separation of concerns |
| Testability | High | ✅ | Dependency injection, repository pattern |
| Performance | High | ✅ | Local-first, <300ms target |
| Scalability | Medium | ✅ | Stateless backend, swappable components |
| Security | High | ✅ | Encryption, secure auth, privacy-first |
| Reliability | High | ✅ | Offline-capable, graceful degradation |
| Usability | High | ✅ | Premium UX, explainability |
| Portability | Medium | ✅ | Flutter (iOS ready), PostgreSQL standard |
| Extensibility | High | ✅ | Modular, abstraction layers |

---

## Conclusion

This architecture provides:

1. **Zero-cost development** (all open-source or free-tier)
2. **Zero-cost deployment** (Render Free + Supabase Free)
3. **Production-ready code** (clean architecture, testable)
4. **Offline-first** (no network dependency for core features)
5. **<300ms risk analysis** (on-device, no API latency)
6. **Explainable AI** (template-based, user-friendly)
7. **Premium UX** (60 FPS, dark mode, animations)
8. **Launch-ready feel** (10 polished features)
9. **Scalability path** (stateless, swappable components)
10. **Privacy-preserving** (local-first, minimal data collection)

**Status**: ✅ ARCHITECTURE FROZEN

**Next**: Generate detailed architecture documents for each subsystem
