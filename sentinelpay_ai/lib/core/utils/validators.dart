/// Input validation utilities
/// Per Security.md — validates UPI IDs and transaction amounts
class Validators {
  Validators._();

  /// UPI ID format: username@bankname
  /// Per Security.md: 3+ alphanumeric chars @ 3+ alpha chars
  static final _upiRegex = RegExp(r'^[a-zA-Z0-9.\-_]{3,}@[a-zA-Z]{3,}$');

  /// Validate UPI ID format
  static bool isValidUpiId(String upiId) {
    if (upiId.isEmpty) return false;
    return _upiRegex.hasMatch(upiId);
  }

  /// Validate transaction amount
  /// Must be > 0 and <= ₹1,00,000
  static bool isValidAmount(double amount) {
    return amount > 0 && amount <= 100000;
  }

  /// Validate PIN format (6 digits)
  static bool isValidPin(String pin) {
    if (pin.length != 6) return false;
    return RegExp(r'^\d{6}$').hasMatch(pin);
  }

  /// Validate merchant name (non-empty, reasonable length)
  static bool isValidMerchantName(String name) {
    return name.isNotEmpty && name.length <= 255;
  }

  /// Validate device ID (UUID format)
  static bool isValidDeviceId(String deviceId) {
    return RegExp(
      r'^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$',
      caseSensitive: false,
    ).hasMatch(deviceId);
  }

  /// Get validation error message for UPI ID
  static String? validateUpiId(String? value) {
    if (value == null || value.isEmpty) {
      return 'UPI ID is required';
    }
    if (!isValidUpiId(value)) {
      return 'Invalid UPI ID format. Expected: name@bank';
    }
    return null;
  }

  /// Get validation error message for amount
  static String? validateAmount(String? value) {
    if (value == null || value.isEmpty) {
      return 'Amount is required';
    }
    final amount = double.tryParse(value);
    if (amount == null) {
      return 'Invalid amount';
    }
    if (amount <= 0) {
      return 'Amount must be greater than ₹0';
    }
    if (amount > 100000) {
      return 'Amount cannot exceed ₹1,00,000';
    }
    return null;
  }

  /// Get validation error message for PIN
  static String? validatePin(String? value) {
    if (value == null || value.isEmpty) {
      return 'PIN is required';
    }
    if (value.length != 6) {
      return 'PIN must be 6 digits';
    }
    if (!RegExp(r'^\d{6}$').hasMatch(value)) {
      return 'PIN must contain only digits';
    }
    return null;
  }
}
