import 'dart:developer' as developer;
import 'package:logger/logger.dart';
import '../config/env_config.dart';

/// Comprehensive logging service with different log levels
class LoggerService {
  static Logger? _logger;

  static Logger get logger {
    _logger ??= Logger(
      printer: PrettyPrinter(
        methodCount: 2,
        errorMethodCount: 8,
        lineLength: 120,
        colors: true,
        printEmojis: true,
      ),
      level: _getLogLevel(),
    );
    return _logger!;
  }

  static Level _getLogLevel() {
    switch (EnvConfig.logLevel.toLowerCase()) {
      case 'verbose':
        return Level.trace;
      case 'debug':
        return Level.debug;
      case 'info':
        return Level.info;
      case 'warning':
        return Level.warning;
      case 'error':
        return Level.error;
      default:
        return Level.info;
    }
  }

  // Convenience methods
  static void debug(String message, [Object? error, StackTrace? stackTrace]) {
    logger.d(message, error: error, stackTrace: stackTrace);
  }

  static void info(String message, [Object? error, StackTrace? stackTrace]) {
    logger.i(message, error: error, stackTrace: stackTrace);
  }

  static void warning(String message, [Object? error, StackTrace? stackTrace]) {
    logger.w(message, error: error, stackTrace: stackTrace);
  }

  static void error(String message, [Object? error, StackTrace? stackTrace]) {
    logger.e(message, error: error, stackTrace: stackTrace);
  }

  static void fatal(String message, [Object? error, StackTrace? stackTrace]) {
    logger.f(message, error: error, stackTrace: stackTrace);
  }

  // Specialized logging methods
  static void apiRequest(
    String method,
    String url, [
    Map<String, dynamic>? data,
  ]) {
    if (EnvConfig.debugMode) {
      logger.d('🌐 API Request: $method $url', error: data);
    }
  }

  static void apiResponse(String url, int statusCode, [dynamic data]) {
    if (EnvConfig.debugMode) {
      logger.d('✅ API Response: $url ($statusCode)', error: data);
    }
  }

  static void apiError(String url, int statusCode, [dynamic error]) {
    logger.e('❌ API Error: $url ($statusCode)', error: error);
  }

  static void websocketEvent(String event, [dynamic data]) {
    if (EnvConfig.debugMode) {
      logger.d('🔌 WebSocket Event: $event', error: data);
    }
  }

  static void authEvent(String event, [dynamic data]) {
    logger.i('🔐 Auth Event: $event', error: data);
  }

  static void walletEvent(String event, [dynamic data]) {
    logger.i('💳 Wallet Event: $event', error: data);
  }

  static void sprayEvent(String event, [dynamic data]) {
    logger.i('💸 Spray Event: $event', error: data);
  }

  static void navigationEvent(String route, [Map<String, dynamic>? params]) {
    if (EnvConfig.debugMode) {
      logger.d('🧭 Navigation: $route', error: params);
    }
  }

  // Performance logging
  static void performance(String operation, Duration duration) {
    if (EnvConfig.debugMode) {
      logger.d('⚡ Performance: $operation took ${duration.inMilliseconds}ms');
    }
  }

  // User action logging
  static void userAction(String action, [Map<String, dynamic>? context]) {
    logger.i('👤 User Action: $action', error: context);
  }

  // Development log (only shows in debug mode)
  static void dev(String message, [Object? data]) {
    if (EnvConfig.debugMode) {
      developer.log(message, name: 'Breeze Dev', error: data);
    }
  }
}
