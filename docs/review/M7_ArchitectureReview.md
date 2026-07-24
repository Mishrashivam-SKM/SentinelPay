# Milestone 7 Architecture Review

## Goal
Establish `AnalysisSession` as the single source of truth for all post-analysis workflows and strictly isolate Dashboard dependencies.

## Key Decisions
- **Hybrid Storage Strategy**: Instead of flattening everything into JSON, the schema relationally maps `started_at`, `risk_level`, `execution_time_ms` to support `COUNT(*)` queries required by the Dashboard. Highly hierarchical data (`FeatureVector`, `AnalysisTrace`) is kept as JSON.
- **Isolating the Dashboard**: The Dashboard UI explicitly pulls from `DashboardRepository` via `GetDashboardSummaryUseCase`. It has no knowledge of `AnalysisSession` or SQLite.
- **Architectural Freeze**: Post-M7, the Core Architecture is completely locked down. No new entities or migrations will be introduced in remaining milestones unless strictly mandated.

## Verdict: ACCEPTED
