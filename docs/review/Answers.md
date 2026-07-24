

## Critical 1 — Feature Scope

**Answer:**

```markdown
The project will follow a phased delivery model.

Demo Day MVP focuses on quality over quantity.

MVP Features:

1. Biometric Authentication
2. Secure Device Registration
3. Dashboard
4. QR Scanner
5. AI Risk Analysis Engine
6. Explainable AI Decision Screen
7. Payment Simulation
8. Transaction History
9. Scam Passport (Merchant/UPI Reputation)
10. Settings

Stretch Goals

11. Community Reports
12. AI Chat Assistant
13. Analytics Dashboard

Future Release

Real UPI
NPCI Integration
Bank APIs
Realtime Community Intelligence
ML Behaviour Engine
Cross-device Sync
```

---

# Critical 2 — AI Provider



## AI Architecture Decision

SentinelPay will use a layered, modular AI architecture.

The fraud detection system must NOT depend on a single technique.

Instead, it should combine multiple intelligence layers.

### Layer 1 — Feature Extraction

Extract contextual signals from every transaction.

Examples:

- Amount
- Merchant type
- Time of day
- QR metadata
- Device trust score
- Device integrity
- Geolocation consistency
- Payment frequency
- Beneficiary history
- Community reputation
- Accessibility service status
- Recent app installs (future)
- Call state (future)
- Screen overlay status (future)

The feature extraction pipeline must be extensible.

---

### Layer 2 — ML Risk Engine

The core fraud decision should be generated using machine learning rather than hard-coded rules wherever practical.

Kiro should evaluate and recommend the best approach considering:

- Zero-cost development
- On-device capability where possible
- Explainability
- Low latency (<300ms preferred)
- Small model size
- Production readiness
- Offline capability

Candidate approaches include:

- Gradient Boosted Trees (XGBoost / LightGBM)
- Random Forest
- Isolation Forest
- One-Class SVM
- Logistic Regression
- Small Neural Network
- Tiny TensorFlow Lite model
- ONNX Runtime
- Hybrid ensemble

Kiro should compare these approaches and justify the selected architecture.

The chosen model should be replaceable without changing the application architecture.

---

### Layer 3 — Risk Aggregation

Combine outputs from:

- ML model
- Device intelligence
- Community intelligence
- Behaviour analysis
- Business heuristics

to generate

- Risk Score
- Confidence
- Fraud Category

---

### Layer 4 — Explainability

The system must explain WHY the decision was made.

Preferred order:

1. Native explainability (feature importance / SHAP-style reasoning)
2. Template-based explanations
3. Optional LLM explanation provider

Business logic must never depend on an LLM.

LLMs may improve explanations only.

---

### Layer 5 — Learning

The architecture should support future retraining using anonymized fraud reports.

Model retraining must be independent of the mobile application.

---

### Requirements

The AI subsystem must satisfy:

- Swappable model architecture
- Offline-capable inference where practical
- Explainable decisions
- Low latency
- Production readiness
- Zero mandatory paid APIs

Kiro should recommend the most suitable open-source ML stack for the MVP while keeping the architecture compatible with future production-scale models.

---

# Critical 3 — Timeline



```markdown
Use Hybrid Specification Mode.

The complete architecture should be planned.

Only the MVP features will receive full implementation.

All remaining features should be documented with implementation-ready specifications.

Do not reduce engineering quality.

Reduce implementation scope instead.
```


---

# Critical 4 — UPI

```markdown
No real UPI integration.

All payment flows are simulated.

The architecture must expose clean interfaces so real NPCI integration can replace the simulation in future.

UI should feel indistinguishable from a production payment experience.
```

---

# High 5 — Backend

```markdown
Backend

FastAPI

Deployment

Render Free

Database

Supabase Free

Storage

Supabase Storage

Architecture

Backend remains stateless.

Business logic separated from AI providers.

No local-only architecture.
```

---

# High 6 — Database

```markdown
Use Supabase Free.

Architecture should remain compatible with PostgreSQL.

Repository Pattern required.

Database provider must be swappable.

No vendor lock-in.

Local development via Docker Compose PostgreSQL.
```

---

# High 7 — Community Intelligence




```markdown
Community Intelligence

Users can anonymously report

QR codes

UPI IDs

Phone numbers

Merchants

Reasons

Fake refund

Investment scam

Digital arrest

Lottery

Customer care fraud

OTP

Reports influence a Community Trust Score.

Community reports never directly block payments.

They increase the AI Risk Score.

Reports require moderation in future versions.

Demo Day uses seeded mock data.
```

---

# High 8 — Offline

```markdown
Offline Mode

Dashboard

History

Settings

Biometric Login

Risk Engine

QR Scanner

All function offline.

Community reports synchronize later.

AI explanations fall back to template engine.

No critical feature should require internet.
```

---

# Medium 9 — Onboarding

```markdown
Three screens.

Welcome

Privacy

Biometric Setup

PIN Setup

Done.

Maximum onboarding time

45 seconds.
```

---

# Medium 10 — AI Failure

```markdown
Rule Engine never fails.

If LLM unavailable

show deterministic explanation.

Never block payment because AI provider failed.

Business logic and explanation layer are independent.
```



# Medium 11 — Dark Mode

```markdown
Dark Mode Only

Premium AMOLED-first experience.

Architecture should support future Light Theme.

Do not implement Light Theme for Demo Day.
```

---

# Low 12–14

Keep simple:

```markdown
Analytics

None for MVP.

Performance

Cold Start <2.5s

Risk Analysis <300ms

Animation 60 FPS

Navigation <200ms

Accessibility

Semantic labels

Large touch targets

Color contrast

Screen reader ready
```

---

# One thing I would change in your entire process

Before it writes a single architecture document, add this instruction to `AI_ORGANIZATION.md`:

```markdown
PHASE -1

Product Experience Definition

Before architecture is designed,

define the emotional experience.

For every screen specify

User emotion before arriving

User emotion after leaving

Primary action

Secondary action

Visual hierarchy

Animation purpose

Trust signals

Cognitive load

Expected completion time

Accessibility considerations

The product should optimize for confidence,

clarity,

and trust,

not feature count.

Every screen should answer:

Why does this screen exist?

Why is this the best UX?

Could Apple, Stripe, Revolut or Linear ship this?

If not,

improve it before implementation.
```

