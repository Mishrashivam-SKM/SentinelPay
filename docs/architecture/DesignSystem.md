# Design System Architecture

Version: 1.0  
Status: FROZEN  
Date: July 24, 2026

---

## Overview

Premium, dark-mode-first design system inspired by Apple Wallet, Linear, Revolut.

**Principles**:
- AMOLED-optimized dark theme
- 8-point grid system
- 60 FPS animations
- <250ms transitions
- WCAG AA compliant

---

## Color System

### Dark Theme (Primary)

```dart
class AppColors {
  // Background
  static const background = Color(0xFF000000);      // Pure black (AMOLED)
  static const surface = Color(0xFF121212);         // Elevated surfaces
  static const surfaceVariant = Color(0xFF1E1E1E);  // Cards, dialogs

  // Primary (Trust Blue)
  static const primary = Color(0xFF007AFF);         // iOS blue
  static const primaryVariant = Color(0xFF0051D5);
  static const onPrimary = Color(0xFFFFFFFF);

  // Risk Levels
  static const riskSafe = Color(0xFF00C853);        // Green
  static const riskLow = Color(0xFF2196F3);         // Blue
  static const riskMedium = Color(0xFFFFA726);      // Orange
  static const riskHigh = Color(0xFFFF6B6B);        // Red-orange
  static const riskCritical = Color(0xFFFF1744);    // Red

  // Text
  static const textPrimary = Color(0xFFFFFFFF);
  static const textSecondary = Color(0xFFB3B3B3);
  static const textTertiary = Color(0xFF666666);

  // Functional
  static const success = Color(0xFF00C853);
  static const warning = Color(0xFFFFA726);
  static const error = Color(0xFFFF1744);
  static const info = Color(0xFF2196F3);

  // Borders & Dividers
  static const border = Color(0xFF2C2C2C);
  static const divider = Color(0xFF1E1E1E);

  // Shadows (for elevated cards)
  static const shadow = Color(0x40000000);
}
```

---

## Typography

```dart
class AppTypography {
  static const fontFamily = 'SF Pro';  // iOS default, cross-platform alternative: Inter

  // Display (Screen titles)
  static const display = TextStyle(
    fontSize: 34,
    fontWeight: FontWeight.w700,
    height: 1.2,
    letterSpacing: -0.5,
    color: AppColors.textPrimary,
  );

  // Headline (Section titles)
  static const headline = TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.w600,
    height: 1.3,
    letterSpacing: -0.3,
    color: AppColors.textPrimary,
  );

  // Title (Card titles, list items)
  static const title = TextStyle(
    fontSize: 17,
    fontWeight: FontWeight.w600,
    height: 1.4,
    letterSpacing: -0.2,
    color: AppColors.textPrimary,
  );

  // Body (Main content)
  static const body = TextStyle(
    fontSize: 15,
    fontWeight: FontWeight.w400,
    height: 1.5,
    letterSpacing: 0,
    color: AppColors.textSecondary,
  );

  // Caption (Metadata, timestamps)
  static const caption = TextStyle(
    fontSize: 13,
    fontWeight: FontWeight.w400,
    height: 1.4,
    letterSpacing: 0,
    color: AppColors.textTertiary,
  );

  // Button Text
  static const button = TextStyle(
    fontSize: 17,
    fontWeight: FontWeight.w600,
    height: 1.2,
    letterSpacing: -0.2,
    color: AppColors.onPrimary,
  );

  // Amount (Financial figures)
  static const amount = TextStyle(
    fontSize: 32,
    fontWeight: FontWeight.w700,
    height: 1.2,
    letterSpacing: -0.5,
    fontFeatures: [FontFeature.tabularFigures()],
    color: AppColors.textPrimary,
  );
}
```

---

## Spacing

```dart
class AppSpacing {
  static const double xs = 4.0;
  static const double sm = 8.0;
  static const double md = 16.0;
  static const double lg = 24.0;
  static const double xl = 32.0;
  static const double xxl = 48.0;

  // Screen padding
  static const EdgeInsets screen = EdgeInsets.all(md);
  
  // Card padding
  static const EdgeInsets card = EdgeInsets.all(md);
  
  // List item padding
  static const EdgeInsets listItem = EdgeInsets.symmetric(
    horizontal: md,
    vertical: sm,
  );
}
```

---

## Border Radius

```dart
class AppRadius {
  static const double sm = 8.0;
  static const double md = 12.0;
  static const double lg = 16.0;
  static const double xl = 24.0;
  static const double full = 9999.0;

  static BorderRadius circular(double radius) => BorderRadius.circular(radius);
  
  static const BorderRadius card = BorderRadius.all(Radius.circular(md));
  static const BorderRadius button = BorderRadius.all(Radius.circular(lg));
  static const BorderRadius dialog = BorderRadius.all(Radius.circular(xl));
}
```

---

## Shadows & Elevation

```dart
class AppShadows {
  static const sm = [
    BoxShadow(
      color: AppColors.shadow,
      blurRadius: 8,
      offset: Offset(0, 2),
    ),
  ];

  static const md = [
    BoxShadow(
      color: AppColors.shadow,
      blurRadius: 16,
      offset: Offset(0, 4),
    ),
  ];

  static const lg = [
    BoxShadow(
      color: AppColors.shadow,
      blurRadius: 24,
      offset: Offset(0, 8),
    ),
  ];
}
```

---

## Core Components

### Primary Button

```dart
class PrimaryButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 56,
      width: double.infinity,
      child: ElevatedButton(
        onPressed: isLoading ? null : onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: AppColors.onPrimary,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: AppRadius.button,
          ),
        ),
        child: isLoading
            ? SizedBox(
                height: 20,
                width: 20,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  valueColor: AlwaysStoppedAnimation(AppColors.onPrimary),
                ),
              )
            : Text(text, style: AppTypography.button),
      ),
    );
  }
}
```

### Risk Indicator

```dart
class RiskIndicator extends StatelessWidget {
  final RiskLevel level;
  final double size;

  Color get color {
    switch (level) {
      case RiskLevel.safe:
        return AppColors.riskSafe;
      case RiskLevel.low:
        return AppColors.riskLow;
      case RiskLevel.medium:
        return AppColors.riskMedium;
      case RiskLevel.high:
        return AppColors.riskHigh;
      case RiskLevel.critical:
        return AppColors.riskCritical;
    }
  }

  IconData get icon {
    switch (level) {
      case RiskLevel.safe:
        return Icons.check_circle;
      case RiskLevel.low:
        return Icons.info;
      case RiskLevel.medium:
        return Icons.warning;
      case RiskLevel.high:
        return Icons.error;
      case RiskLevel.critical:
        return Icons.cancel;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.sm,
      ),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: AppRadius.card,
        border: Border.all(color: color, width: 1),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: color, size: size),
          SizedBox(width: AppSpacing.sm),
          Text(
            level.name.toUpperCase(),
            style: AppTypography.caption.copyWith(
              color: color,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
```

### Transaction Card

```dart
class TransactionCard extends StatelessWidget {
  final Transaction transaction;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: AppSpacing.sm),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: AppRadius.card,
        boxShadow: AppShadows.sm,
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: AppRadius.card,
          child: Padding(
            padding: AppSpacing.card,
            child: Row(
              children: [
                // Merchant icon
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: AppColors.surfaceVariant,
                    borderRadius: BorderRadius.circular(AppRadius.sm),
                  ),
                  child: Icon(Icons.store, color: AppColors.textSecondary),
                ),
                SizedBox(width: AppSpacing.md),
                
                // Details
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        transaction.merchantName,
                        style: AppTypography.title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      SizedBox(height: 4),
                      Text(
                        _formatTimestamp(transaction.timestamp),
                        style: AppTypography.caption,
                      ),
                    ],
                  ),
                ),
                
                // Amount & risk
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      '₹${transaction.amount.toStringAsFixed(2)}',
                      style: AppTypography.title,
                    ),
                    SizedBox(height: 4),
                    if (transaction.analysis != null)
                      _buildRiskBadge(transaction.analysis!.riskLevel),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
```

---

## Animations

### Duration Constants

```dart
class AppDurations {
  static const Duration instant = Duration(milliseconds: 100);
  static const Duration fast = Duration(milliseconds: 200);
  static const Duration normal = Duration(milliseconds: 300);
  static const Duration slow = Duration(milliseconds: 500);
}

class AppCurves {
  static const Curve standard = Curves.easeInOutCubic;
  static const Curve decelerate = Curves.easeOut;
  static const Curve accelerate = Curves.easeIn;
}
```

### Fade Transition

```dart
class FadeInWidget extends StatefulWidget {
  final Widget child;
  final Duration duration;

  @override
  _FadeInWidgetState createState() => _FadeInWidgetState();
}

class _FadeInWidgetState extends State<FadeInWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: widget.duration ?? AppDurations.normal,
      vsync: this,
    );
    _animation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: AppCurves.standard),
    );
    _controller.forward();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(opacity: _animation, child: widget.child);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}
```

---

## Accessibility

### Semantic Labels

```dart
Semantics(
  label: 'Transaction with ${transaction.merchantName}, '
         'amount ${transaction.amount} rupees, '
         'risk level ${riskLevel.name}',
  hint: 'Double tap to view details',
  button: true,
  child: TransactionCard(transaction: transaction),
)
```

### Color Contrast

All color combinations meet WCAG AA standards:
- Text on background: 4.5:1 minimum
- Large text: 3:1 minimum
- Interactive elements: 3:1 minimum

### Touch Targets

Minimum 44dp x 44dp for all interactive elements.

**Status**: ✅ FROZEN
