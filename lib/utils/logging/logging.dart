import 'dart:developer';
import 'package:flutter/foundation.dart';

class Logger {
  static bool isLoggerActive = const bool.fromEnvironment('logger');

  /// Logs [message] at level INFO.
  ///
  /// The message will be displayed in the console if the application is running in
  /// debug mode.
  ///
  static void logInfo(String message) {
    _log('INFO', message);
  }

  /// Logs [message] with a specified [title] at the DEBUG level.
  ///
  /// The message will be displayed in the console if the application is running in
  /// debug mode.
  static void logDebug({required String message, required String title}) {
    _log(title, message);
  }

  /// Logs [message] at level SUCCESS.
  ///
  /// The message will be displayed in the console if the application is running in
  /// debug mode.
  static void logSuccess(String message) {
    _log('SUCCESS', message);
  }

  /// Logs [message] at level WARNING.
  ///
  /// The message will be displayed in the console if the application is running in
  /// debug mode.
  static void logWarning(String message) {
    _log('WARNING', message);
  }

  /// Logs [message] at level ERROR.
  ///
  /// The message will be displayed in the console if the application is running in
  /// debug mode.
  ///
  /// If [error] is not null, it is logged as an error object.
  ///
  /// If [stackTrace] is not null, it is logged as a stack trace.
  static void logError(
    String message, {
    Object? error,
    StackTrace? stackTrace,
  }) {
    _log('ERROR', message, error: error, stackTrace: stackTrace);
  }

  static void _log(
    String prefix,
    String message, {
    Object? error,
    StackTrace? stackTrace,
  }) {
    if (kDebugMode && isLoggerActive) {
      log(
        message.length > 10000 ? '${message.substring(0, 10000)}...' : message,
        name: prefix,
        error: error,
        stackTrace: stackTrace,
        level: _getLogLevel(prefix),
      );
    }
  }

  static int _getLogLevel(String prefix) {
    switch (prefix) {
      case 'ERROR':
        return 1000;
      case 'WARNING':
        return 900;
      case 'SUCCESS':
        return 800;
      case 'INFO':
        return 800;
      case 'DEBUG':
      default:
        return 700;
    }
  }
}
