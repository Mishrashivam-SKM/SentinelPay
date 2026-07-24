/// Environment configuration
/// Per Architecture.md: environment management for development, staging, production.
/// Switching environments requires NO code changes — only constructor parameter.
enum Environment { development, demo, staging, production }

class EnvironmentConfig {
  final Environment environment;
  final String apiBaseUrl;
  final bool enableLogging;
  final bool enableCrashReporting;

  const EnvironmentConfig._({
    required this.environment,
    required this.apiBaseUrl,
    required this.enableLogging,
    required this.enableCrashReporting,
  });

  /// Development environment
  static const development = EnvironmentConfig._(
    environment: Environment.development,
    apiBaseUrl: 'http://localhost:8000/api/v1',
    enableLogging: true,
    enableCrashReporting: false,
  );

  /// Demo environment (Tuned for presentation)
  static const demo = EnvironmentConfig._(
    environment: Environment.demo,
    apiBaseUrl: 'http://localhost:8000/api/v1',
    enableLogging: true,
    enableCrashReporting: false,
  );

  /// Staging environment (Render)
  static const staging = EnvironmentConfig._(
    environment: Environment.staging,
    apiBaseUrl: 'https://sentinelpay-api.onrender.com/api/v1',
    enableLogging: true,
    enableCrashReporting: false,
  );

  /// Production environment
  static const production = EnvironmentConfig._(
    environment: Environment.production,
    apiBaseUrl: 'https://sentinelpay-api.onrender.com/api/v1',
    enableLogging: false,
    enableCrashReporting: true,
  );

  bool get isDevelopment => environment == Environment.development;
  bool get isDemo => environment == Environment.demo;
  bool get isStaging => environment == Environment.staging;
  bool get isProduction => environment == Environment.production;
}
