/// Application-wide constants
/// Centralizes all configuration values to prevent hardcoding
class AppConstants {
  AppConstants._();

  // Application Identity
  static const String appName = 'SentinelPay AI';
  static const String appTagline = "India's safest AI-powered UPI protection";
  static const String appVersion = '0.1.0';

  // Database Configuration
  static const String databaseName = 'sentinelpay.db';
  static const int databaseVersion = 2;

  // Authentication
  static const Duration authTimeout = Duration(minutes: 5);
  static const int pinLength = 6;
  static const int maxPinAttempts = 5;

  // Performance Targets
  static const Duration riskAnalysisTarget = Duration(milliseconds: 300);
  static const Duration navigationTarget = Duration(milliseconds: 200);
  static const Duration coldStartTarget = Duration(milliseconds: 2500);

  // API Configuration
  static const Duration apiConnectTimeout = Duration(seconds: 5);
  static const Duration apiReceiveTimeout = Duration(seconds: 3);
  static const int apiMaxRetries = 3;
  static const int rateLimit = 100; // requests per minute

  // Cache Configuration
  static const Duration trustScoreCacheDuration = Duration(hours: 1);
  static const int transactionHistoryLimit = 100;

  // Risk Score Thresholds
  static const double riskSafeMax = 20.0;
  static const double riskLowMax = 40.0;
  static const double riskMediumMax = 70.0;
  static const double riskHighMax = 90.0;
  // Above 90 = Critical

  // Transaction Limits
  static const double maxTransactionAmount = 100000.0; // ₹1 lakh

  // UI Configuration
  static const double minTouchTarget = 44.0; // WCAG AA minimum
  static const int transactionRetentionDays = 90;
}
