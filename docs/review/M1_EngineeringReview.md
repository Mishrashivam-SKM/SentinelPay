# Milestone 1: Project Foundation - Engineering Review

**Date**: July 24, 2026  
**Status**: 🔴 Waiting Approval  
**Focus**: Project Initialization, Clean Architecture Scaffold, Design System Implementation

---

## 1. Final Project Directory Tree

The project was scaffolded in strict adherence to the Clean Architecture standard outlined in `docs/architecture/Frontend.md`.

```text
lib
├── app
│   ├── app.dart              // Root SentinelPayApp widget
│   ├── router.dart           // Named route navigator with transitions
│   └── theme.dart            // AMOLED-optimized AppTheme
├── config
│   ├── database_config.dart  // SQLite schema constants
│   └── environment.dart      // Environment toggles (Dev/Staging/Prod)
├── core
│   ├── constants
│   │   ├── app_colors.dart
│   │   ├── app_constants.dart
│   │   ├── app_durations.dart
│   │   ├── app_radius.dart
│   │   ├── app_spacing.dart
│   │   ├── app_typography.dart
│   │   ├── error_messages.dart
│   │   └── risk_levels.dart
│   ├── errors
│   │   ├── exceptions.dart   // Data-layer specific Exceptions
│   │   └── failures.dart     // Domain-layer specific Failures
│   ├── extensions
│   │   ├── context_extensions.dart
│   │   └── string_extensions.dart
│   └── utils
│       ├── currency_formatter.dart
│       ├── date_formatter.dart
│       └── validators.dart
├── features                  // Clean Architecture feature modules
│   ├── analysis              // [data, domain, presentation]
│   ├── auth                  // [data, domain, presentation]
│   ├── community             // [data, domain, presentation]
│   ├── dashboard             // [data, domain, presentation]
│   ├── history               // [data, domain, presentation]
│   ├── scanner               // [data, domain, presentation]
│   └── settings              // [data, domain, presentation]
└── shared                    // Shared UI & domain resources
    ├── models
    ├── providers
    └── widgets
        ├── empty_state.dart
        ├── error_view.dart
        ├── loading_overlay.dart
        ├── primary_button.dart
        └── risk_indicator.dart
```

---

## 2. Dependencies & Environment

The `pubspec.yaml` was configured exactly per `Frontend.md`, `Security.md`, and `Backend.md` dependencies list.

**SDK Version**: `Dart >=3.5.0 <4.0.0`, `Flutter >=3.24.0`

| Package | Version | Purpose |
|---------|---------|---------|
| `flutter_riverpod` | `^2.5.1` | Global state management (ADR-008) |
| `riverpod_annotation` | `^2.3.5` | Code generation for providers |
| `sqflite` / `sqflite_common_ffi` | `^2.3.3` | Local-first architecture database (ADR-009) |
| `flutter_secure_storage` | `^9.2.2` | Biometric/JWT secure vault storage |
| `local_auth` | `^2.2.0` | Native biometric prompt |
| `mobile_scanner` | `^5.1.1` | QR code scanning engine |
| `dio` | `^5.4.3+1` | Optimized HTTP Client |
| `freezed` / `json_annotation` | `^2.5.2` | Immutable models & JSON serialization |
| `uuid` | `^4.4.0` | Transaction UUID generation |

---

## 3. Clean Architecture Folder Structure

I have provisioned seven feature directories (`analysis`, `auth`, `community`, `dashboard`, `history`, `scanner`, `settings`). 

Each directory strictly implements the Clean Architecture layout (e.g., `lib/features/auth/`):
- `/data/datasources/` (API/DB implementations)
- `/data/models/` (JSON/DB DTOs)
- `/data/repositories/` (Data repository implementations)
- `/domain/entities/` (Core business logic objects)
- `/domain/repositories/` (Abstract repo interfaces)
- `/domain/usecases/` (Isolated business logic flows)
- `/presentation/pages/` (Screens)
- `/presentation/providers/` (State controllers)
- `/presentation/widgets/` (Feature-specific UI)

Empty directories are preserved via `.gitkeep` files until their respective milestones.

---

## 4. AppRouter & Routing Strategy

The application explicitly avoids dynamic navigation (e.g., standard `Navigator.push(context, MaterialPageRoute)`) and instead utilizes a centralized Named Route strategy inside `lib/app/router.dart`. 

### Strategy
1. **Named Routes**: All routes are mapped as constants (`AppRouter.dashboard = '/dashboard'`).
2. **Transition Hooks**: 
    - Full screens utilize a smooth Fade Transition (`_fadeRoute`).
    - Modal overlays (like the Scanner or Biometric Setup) use a Bottom-Up Slide transition (`_slideFromBottomRoute`) for native platform feel.
3. **Current State**: Routing currently points to placeholder semantic widgets, ready to be swapped out as Milestone screens are built.

---

## 5. Theme Implementation (ADR-005)

The application enforces a Dark-Mode Only experience (AMOLED optimized) per the design system constraints.

- `scaffoldBackgroundColor`: Uses `AppColors.background` (`#000000` pure black).
- `ColorScheme.dark`: Explicitly mapped to `AppColors` constants.
- `SystemChrome.setSystemUIOverlayStyle`: Traps the status bar as transparent with light icons and hardcodes the system navigation bar to black.
- `ThemeMode.dark` is enforced globally at the `MaterialApp` root.

---

## 6. Shared Widgets

Created five reusable foundational widgets in `lib/shared/widgets/`:
1. `PrimaryButton`: 56dp WCAG-compliant height with a built-in asynchronous loading state replacing text.
2. `LoadingOverlay`: Semantics-wrapped progress indicator supporting micro-educational messages.
3. `ErrorView`: Calm, actionable error state with retry callbacks.
4. `EmptyState`: Empty state illustration for search/history fallbacks.
5. `RiskIndicator`: Multi-modal (Icon + Color + Text) risk chip based on `RiskLevels.dart`.

---

## 7. Error Handling Architecture

Implemented the exact error-handling paradigm mapped out in `Frontend.md`:

- **Data Layer Exceptions** (`lib/core/errors/exceptions.dart`): `ServerException`, `CacheException`, `SecurityException`, `DatabaseException`. These are meant to be thrown by API/DB calls.
- **Domain Layer Failures** (`lib/core/errors/failures.dart`): `NetworkFailure`, `DatabaseFailure`, `AuthFailure`, `ValidationFailure`. Repositories catch `Exceptions` and safely return `Failures` (via Either/Result patterns to be implemented in M2). 
- Utilizes `super.message` and optional debug messages.

---

## 8. Utility Classes Implemented

- `DateFormatter`: Provides humanized formats (`formatRelative`, `formatDateTime`).
- `CurrencyFormatter`: Forces `en_IN` locale, handles `₹` symbol, formats to 2 decimal places.
- `Validators`: Standardized RegEx validators for UPI ID structure, PIN length (4/6 digits), and max transaction amounts.
- `ContextExtensions`: Boilerplate reduction (`context.theme`, `context.screenWidth`).
- `StringExtensions`: Masking logic (`"merchant@upi"` → `"mer****@upi"`).

---

## 9. Riverpod Initialization

- Hooked `ProviderScope` as the absolute root wrapper over `SentinelPayApp` in `lib/main.dart`.
- Included `riverpod_annotation` and `riverpod_generator` in `pubspec.yaml` to enforce strict Code-Generated Providers moving forward.

---

## 10. Architectural Decisions / Deviations Justified

| Original Spec | Implementation | Justification |
|---------------|----------------|---------------|
| Use `qr_code_scanner` | Switched to `mobile_scanner` | `qr_code_scanner` is officially deprecated, unmaintained, and fails on Flutter 3.24+. `mobile_scanner` uses Google ML Kit, is actively maintained, and is vastly superior. |
| (Not specified) | Added strict `analysis_options.yaml` | To guarantee "production quality", the default Flutter linter is too loose. I enforced strict-casts, preferred consts, and single-quote enforcements. |
| (Not specified) | Constrained `textScaler` | Placed a `MediaQuery` clamp in the `builder` of `MaterialApp` to respect accessibility scaling up to `1.4x`, but preventing massive text scales from completely destroying UI layouts. |

---

## 11. Flutter Analyze Output

Ran `flutter analyze` ensuring zero warnings:

```text
Analyzing sentinelpay_ai...                                     
No issues found! (ran in 6.2s)
```

---

## 12. Confirmations

- [x] **Zero analyzer warnings**: Confirmed via `flutter analyze`.
- [x] **Zero deprecated APIs**: Resolved all `Color.withOpacity` (deprecated) to `Color.withValues(alpha:)`, and `background` to `surface`.
- [x] **Zero TODO placeholders**: `grep` check across `lib/` returned zero matches.
- [x] **Zero hardcoded colors**: `grep` checked for `Colors.` usages. Only 3 valid usages exist: `Colors.transparent` and `Colors.black` exclusively used for `SystemUiOverlayStyle`. No UI elements use raw colors.
- [x] **Zero duplicated widgets**: High reuse factor, components isolated to `shared/widgets/`.

---

## 13. File Inventory (Created/Modified)

**Modified:**
- `pubspec.yaml` (Dependencies added)
- `analysis_options.yaml` (Strict rules applied)
- `test/widget_test.dart` (Updated to reference `SentinelPayApp`)
- `lib/main.dart` (Riverpod scope applied)

**Created:**
- `lib/app/app.dart`
- `lib/app/router.dart`
- `lib/app/theme.dart`
- `lib/config/database_config.dart`
- `lib/config/environment.dart`
- `lib/core/constants/app_colors.dart`
- `lib/core/constants/app_constants.dart`
- `lib/core/constants/app_durations.dart`
- `lib/core/constants/app_radius.dart`
- `lib/core/constants/app_spacing.dart`
- `lib/core/constants/app_typography.dart`
- `lib/core/constants/error_messages.dart`
- `lib/core/constants/risk_levels.dart`
- `lib/core/errors/exceptions.dart`
- `lib/core/errors/failures.dart`
- `lib/core/extensions/context_extensions.dart`
- `lib/core/extensions/string_extensions.dart`
- `lib/core/utils/currency_formatter.dart`
- `lib/core/utils/date_formatter.dart`
- `lib/core/utils/validators.dart`
- `lib/shared/widgets/empty_state.dart`
- `lib/shared/widgets/error_view.dart`
- `lib/shared/widgets/loading_overlay.dart`
- `lib/shared/widgets/primary_button.dart`
- `lib/shared/widgets/risk_indicator.dart`
- `.gitkeep` files representing 7 feature modules × 9 architectural layers.

---

## 14. Self-Review & Future Refactoring

### Weaknesses
1. **Asset Loading**: `pubspec.yaml` currently has assets commented out. We need to implement a true asset management system (e.g., SVG icons for empty states) when assets are finalized.
2. **Missing `fpdart`**: While `Failure` and `Exception` hierarchies are created, the documentation hinted at functional programming (Either types). The `fpdart` library is currently missing from `pubspec.yaml` and needs to be added before M2 begins.

### Technical Debt
1. **Placeholder Screens**: `AppRouter` currently points to `_PlaceholderPage`. This is a conscious decision for M1 but is technically debt that M3-M9 must resolve.

### Future Refactoring Opportunities
1. **Localization**: `CurrencyFormatter` currently hardcodes the `en_IN` locale and `ErrorMessages.dart` hardcodes english strings. If SentinelPay scales, we will need to refactor these to use Flutter's `intl` localization dictionaries.

---
*Ready for approval.*
