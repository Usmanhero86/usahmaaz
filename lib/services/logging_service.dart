import 'package:logger/logger.dart';
import '../config/environment.dart';

/// Centralized logging service for the application
/// Replaces all print() statements with proper logging
class LoggingService {
  // Private constructor
  LoggingService._();

  static final Logger _logger = Logger(
    printer: PrettyPrinter(
      methodCount: 2,
      errorMethodCount: 8,
      lineLength: 120,
      colors: true,
      printEmojis: true,
      dateTimeFormat: DateTimeFormat.onlyTimeAndSinceStart,
    ),
    level: Environment.enableLogging ? Level.debug : Level.error,
  );

  /// Log debug messages (development only)
  static void debug(String message, [dynamic data]) {
    if (Environment.enableLogging) {
      _logger.d(message, error: data);
    }
  }

  /// Log informational messages
  static void info(String message, [dynamic data]) {
    _logger.i(message, error: data);
  }

  /// Log warning messages
  static void warning(String message, [dynamic data]) {
    _logger.w(message, error: data);
  }

  /// Log error messages with optional error object and stack trace
  static void error(String message, [dynamic error, StackTrace? stackTrace]) {
    _logger.e(
      message,
      error: error,
      stackTrace: stackTrace ?? StackTrace.current,
    );
  }

  /// Log API requests
  static void apiRequest(String method, String url, [dynamic body]) {
    if (Environment.enableLogging) {
      _logger.d('🔄 API Request: $method $url', error: body);
    }
  }

  /// Log API responses
  static void apiResponse(int statusCode, String url, [dynamic body]) {
    if (Environment.enableLogging) {
      if (statusCode >= 200 && statusCode < 300) {
        _logger.i('✅ API Response: $statusCode $url', error: body);
      } else {
        _logger.w('⚠️ API Response: $statusCode $url', error: body);
      }
    }
  }

  /// Log API errors
  static void apiError(String url, dynamic error, [StackTrace? stackTrace]) {
    _logger.e(
      '❌ API Error: $url',
      error: error,
      stackTrace: stackTrace ?? StackTrace.current,
    );
  }

  /// Log navigation events
  static void navigation(String route, [dynamic arguments]) {
    if (Environment.enableLogging) {
      _logger.d('🧭 Navigation: $route', error: arguments);
    }
  }

  /// Log authentication events
  static void auth(String event, [dynamic data]) {
    _logger.i('🔐 Auth: $event', error: data);
  }

  /// Log cache operations
  static void cache(String operation, [dynamic data]) {
    if (Environment.enableLogging) {
      _logger.d('💾 Cache: $operation', error: data);
    }
  }
}
