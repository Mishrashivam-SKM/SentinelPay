/// Exception classes for data layer error reporting
/// These are thrown by data sources and caught by repository implementations,
/// which convert them to Failure types for the domain layer.
class ServerException implements Exception {
  final String message;
  final int? statusCode;

  const ServerException(this.message, {this.statusCode});

  @override
  String toString() => 'ServerException($statusCode): $message';
}

class NetworkException implements Exception {
  final String message;

  const NetworkException([this.message = 'Network connection failed']);

  @override
  String toString() => 'NetworkException: $message';
}

class DatabaseException implements Exception {
  final String message;
  final String? debugMessage;

  const DatabaseException([this.message = 'Database operation failed', this.debugMessage]);

  @override
  String toString() => 'DatabaseException: $message ${debugMessage != null ? "($debugMessage)" : ""}';
}

class SecurityException implements Exception {
  final String message;
  final String? debugMessage;

  const SecurityException([this.message = 'Security operation failed', this.debugMessage]);

  @override
  String toString() => 'SecurityException: $message ${debugMessage != null ? "($debugMessage)" : ""}';
}

class CacheException implements Exception {
  final String message;

  const CacheException([this.message = 'Cache operation failed']);

  @override
  String toString() => 'CacheException: $message';
}

class AuthenticationException implements Exception {
  final String message;

  const AuthenticationException([this.message = 'Authentication failed']);

  @override
  String toString() => 'AuthenticationException: $message';
}

class ScannerException implements Exception {
  final String message;

  const ScannerException([this.message = 'Scanner operation failed']);

  @override
  String toString() => 'ScannerException: $message';
}
