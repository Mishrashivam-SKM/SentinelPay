/// String utility extensions
extension StringExtensions on String {
  /// Capitalize first letter
  String get capitalized {
    if (isEmpty) return this;
    return '${this[0].toUpperCase()}${substring(1)}';
  }

  /// Capitalize each word
  String get titleCase {
    if (isEmpty) return this;
    return split(' ').map((word) => word.capitalized).join(' ');
  }

  /// Truncate with ellipsis
  String truncate(int maxLength) {
    if (length <= maxLength) return this;
    return '${substring(0, maxLength)}…';
  }

  /// Mask sensitive data (e.g., UPI IDs)
  /// "merchant@upi" → "mer****@upi"
  String get masked {
    if (isEmpty) return this;

    final parts = split('@');
    if (parts.length != 2) {
      if (length <= 4) return '****';
      return '${substring(0, 3)}${'*' * (length - 3)}';
    }

    final username = parts[0];
    final domain = parts[1];
    if (username.length <= 3) {
      return '${'*' * username.length}@$domain';
    }
    return '${username.substring(0, 3)}${'*' * (username.length - 3)}@$domain';
  }

  /// Check if string is a valid UPI ID format
  bool get isValidUpiId {
    return RegExp(r'^[a-zA-Z0-9.\-_]{3,}@[a-zA-Z]{3,}$').hasMatch(this);
  }

  /// Remove leading/trailing whitespace and collapse internal whitespace
  String get normalized {
    return trim().replaceAll(RegExp(r'\s+'), ' ');
  }
}
