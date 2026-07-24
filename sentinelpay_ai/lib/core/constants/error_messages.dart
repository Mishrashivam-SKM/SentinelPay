/// User-facing error messages
/// Calm, actionable messages per Architecture.md error handling strategy
class ErrorMessages {
  ErrorMessages._();

  // Network Errors
  static const String networkUnavailable =
      'No internet connection. Using offline mode.';
  static const String networkTimeout =
      'Connection timed out. Please try again.';
  static const String serverError =
      'Something went wrong on our end. Please try again later.';

  // Database Errors
  static const String databaseError =
      'Unable to save data. Using temporary storage.';
  static const String databaseCorrupted =
      'Local data needs repair. Please restart the app.';

  // Authentication Errors
  static const String biometricFailed =
      'Biometric authentication failed. Use PIN instead.';
  static const String biometricNotAvailable =
      'Biometric authentication is not available on this device.';
  static const String pinIncorrect = 'Incorrect PIN. Please try again.';
  static const String pinAttemptsExceeded =
      'Too many incorrect attempts. Please wait before trying again.';
  static const String authRequired =
      'Authentication required. Please verify your identity.';

  // QR Scanner Errors
  static const String cameraPermissionDenied =
      'Camera permission is required to scan QR codes.';
  static const String invalidQrCode =
      'Invalid QR code. Please try a different code or enter UPI ID manually.';
  static const String qrScanFailed =
      'Unable to scan QR code. Enter UPI ID manually.';

  // Fraud Engine Errors
  static const String analysisIncomplete =
      'Analysis incomplete. Proceed with caution.';
  static const String analysisTimeout =
      'Analysis is taking longer than expected. Using available data.';

  // Community Errors
  static const String reportSubmitFailed =
      'Unable to submit report now. It will be sent when connection is available.';
  static const String trustScoreUnavailable =
      'Trust score unavailable. Analysis will use other signals.';

  // Validation Errors
  static const String invalidUpiId =
      'Invalid UPI ID format. Expected format: name@bank';
  static const String invalidAmount =
      'Invalid amount. Must be between ₹1 and ₹1,00,000.';

  // Generic
  static const String unknownError =
      'An unexpected error occurred. Please try again.';
  static const String rateLimitExceeded =
      'Too many requests. Please wait a moment.';
}
