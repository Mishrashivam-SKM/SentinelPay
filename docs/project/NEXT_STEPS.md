# Next Steps

**Last Updated**: July 25, 2026  
**Status**: All milestones complete. No further implementation planned before Demo Day.

---

## Immediate

There are no implementation tasks remaining. The project is in **stabilization mode**.

The only remaining actions are:

1. **Build APK** — Run `flutter build apk` on a machine with Android SDK installed.
2. **Physical Device Test** — Test on actual Android/iOS device to validate camera scanner, biometrics, and animations.
3. **Demo Rehearsal** — Walk through the complete user flow end-to-end.

---

## Post-Demo Day (Future)

These are enhancements that would be valuable after Demo Day but are explicitly out of scope for the current release:

### High Priority
- **Cloud Sync**: Sync local `AnalysisSession` records to a remote backend (Supabase) for cross-device history.
- **Live Community Intelligence**: Replace seeded demo data with real-time fraud trend fetching from a REST API.
- **ML Model Integration**: Replace the heuristic rule engine with a localized ONNX/TFLite model for actual machine learning inference.

### Medium Priority
- **Device Trust Signal**: Implement actual device fingerprinting and trust scoring.
- **Community Alert Aggregation**: Implement real community-reported scam tracking.
- **Export/Share Analysis**: Allow users to export or share fraud analysis reports.
- **Settings Page**: Build a settings page for user preferences, notification controls, etc.

### Low Priority
- **Remove Unused Shared Widgets**: 5 widgets in `shared/widgets/` exist but are never imported. They were created as scaffolding during M1 and can be removed or integrated.
- **Remove Unused Utils**: `boolean_converter`, `currency_formatter`, `date_formatter`, `validators` exist but are not actively used. Retain or remove based on future needs.
- **Light Mode Theme**: Currently dark mode only (ADR-004). Light mode can be added post-demo.

---

**Status**: ✅ NO IMPLEMENTATION ACTIONS REMAINING
