/// Failure classes for typed error handling
/// Per Frontend.md error handling pattern — domain layer uses Failure types
/// to communicate errors without leaking implementation details.
abstract class Failure {
  final String message;
  final String? debugMessage;

  const Failure(this.message, {this.debugMessage});

  @override
  String toString() => 'Failure: $message';
}

/// Network-related failures (timeouts, no internet, server errors)
class NetworkFailure extends Failure {
  const NetworkFailure([
    super.message = 'Network error',
    String? debugMessage,
  ]) : super(debugMessage: debugMessage);
}

/// Local database failures (SQLite errors, disk full, corruption)
class DatabaseFailure extends Failure {
  const DatabaseFailure([
    super.message = 'Database error',
    String? debugMessage,
  ]) : super(debugMessage: debugMessage);
}

/// Authentication failures (biometric, PIN, JWT)
class AuthFailure extends Failure {
  const AuthFailure([
    super.message = 'Authentication failed',
    String? debugMessage,
  ]) : super(debugMessage: debugMessage);
}

/// Input validation failures (invalid UPI ID, amount, etc.)
class ValidationFailure extends Failure {
  const ValidationFailure(
    super.message, {
    super.debugMessage,
  });
}

/// QR scanner failures (camera permission, invalid QR, decode error)
class ScannerFailure extends Failure {
  const ScannerFailure([
    super.message = 'Scanner error',
    String? debugMessage,
  ]) : super(debugMessage: debugMessage);
}

/// Fraud engine failures (rule execution error, timeout)
class AnalysisFailure extends Failure {
  const AnalysisFailure([
    super.message = 'Analysis error',
    String? debugMessage,
  ]) : super(debugMessage: debugMessage);
}

/// Rate limiting failure
class RateLimitFailure extends Failure {
  const RateLimitFailure([
    super.message = 'Too many requests',
    String? debugMessage,
  ]) : super(debugMessage: debugMessage);
}
