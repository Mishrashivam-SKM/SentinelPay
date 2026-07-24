import 'package:intl/intl.dart';

/// Currency formatting utilities
/// Indian Rupee (₹) formatting with proper locale
class CurrencyFormatter {
  CurrencyFormatter._();

  static final _inr = NumberFormat.currency(
    locale: 'en_IN',
    symbol: '₹',
    decimalDigits: 2,
  );

  static final _inrCompact = NumberFormat.compactCurrency(
    locale: 'en_IN',
    symbol: '₹',
    decimalDigits: 0,
  );

  static final _inrNoDecimal = NumberFormat.currency(
    locale: 'en_IN',
    symbol: '₹',
    decimalDigits: 0,
  );

  /// Format as Indian Rupee: "₹1,50,000.00"
  static String format(double amount) => _inr.format(amount);

  /// Compact format: "₹1.5L"
  static String compact(double amount) => _inrCompact.format(amount);

  /// No decimal places: "₹1,50,000"
  static String formatWhole(double amount) => _inrNoDecimal.format(amount);

  /// Accessible amount for screen readers: "1 lakh 50 thousand rupees"
  static String accessible(double amount) {
    if (amount >= 10000000) {
      final crores = amount / 10000000;
      return '${crores.toStringAsFixed(1)} crore rupees';
    } else if (amount >= 100000) {
      final lakhs = amount / 100000;
      return '${lakhs.toStringAsFixed(1)} lakh rupees';
    } else if (amount >= 1000) {
      final thousands = amount / 1000;
      return '${thousands.toStringAsFixed(1)} thousand rupees';
    } else {
      return '${amount.toStringAsFixed(0)} rupees';
    }
  }
}
