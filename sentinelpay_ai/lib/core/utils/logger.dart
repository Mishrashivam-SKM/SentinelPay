import 'dart:developer' as dev;
import 'package:flutter/foundation.dart';

/// Logging severity levels
enum LogLevel { debug, info, warning, error, wtf }

/// Core logging abstraction
/// Allows swapping underlying logging implementations (e.g. Console, Firebase Crashlytics, Datadog)
/// without changing application code.
abstract class Logger {
  void d(String message, [dynamic error, StackTrace? stackTrace]);
  void i(String message, [dynamic error, StackTrace? stackTrace]);
  void w(String message, [dynamic error, StackTrace? stackTrace]);
  void e(String message, [dynamic error, StackTrace? stackTrace]);
  void wtf(String message, [dynamic error, StackTrace? stackTrace]);
}

/// Simple console logger implementation using Dart's developer log
class ConsoleLogger implements Logger {
  const ConsoleLogger();

  void _log(LogLevel level, String message, [dynamic error, StackTrace? stackTrace]) {
    if (!kDebugMode) return;

    final prefix = _getPrefix(level);
    final color = _getColor(level);
    const reset = '\x1B[0m';

    final formattedMessage = '$color$prefix $message$reset';

    dev.log(
      formattedMessage,
      time: DateTime.now(),
      level: level.index,
      error: error,
      stackTrace: stackTrace,
    );
  }

  @override
  void d(String message, [dynamic error, StackTrace? stackTrace]) =>
      _log(LogLevel.debug, message, error, stackTrace);

  @override
  void i(String message, [dynamic error, StackTrace? stackTrace]) =>
      _log(LogLevel.info, message, error, stackTrace);

  @override
  void w(String message, [dynamic error, StackTrace? stackTrace]) =>
      _log(LogLevel.warning, message, error, stackTrace);

  @override
  void e(String message, [dynamic error, StackTrace? stackTrace]) =>
      _log(LogLevel.error, message, error, stackTrace);

  @override
  void wtf(String message, [dynamic error, StackTrace? stackTrace]) =>
      _log(LogLevel.wtf, message, error, stackTrace);

  String _getPrefix(LogLevel level) {
    switch (level) {
      case LogLevel.debug:
        return '🐛 [DEBUG]';
      case LogLevel.info:
        return '💡 [INFO]';
      case LogLevel.warning:
        return '⚠️ [WARNING]';
      case LogLevel.error:
        return '🛑 [ERROR]';
      case LogLevel.wtf:
        return '💀 [WTF]';
    }
  }

  String _getColor(LogLevel level) {
    switch (level) {
      case LogLevel.debug:
        return '\x1B[36m'; // Cyan
      case LogLevel.info:
        return '\x1B[32m'; // Green
      case LogLevel.warning:
        return '\x1B[33m'; // Yellow
      case LogLevel.error:
        return '\x1B[31m'; // Red
      case LogLevel.wtf:
        return '\x1B[35m'; // Magenta
    }
  }
}

/// Global logger instance singleton.
/// In a production environment with Riverpod, this can also be provided via Provider,
/// but a global instance is useful for logging outside of Riverpod scope.
// ignore: constant_identifier_names
const AppLogger = ConsoleLogger();
