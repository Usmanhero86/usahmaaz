import '../../services/logging_service.dart';

/// Legacy logger helper - now delegates to LoggingService
/// This maintains backward compatibility with existing code
@Deprecated('Use LoggingService instead')
class ULoggerHelper {
  ULoggerHelper._();

  static void debug(String message) {
    LoggingService.debug(message);
  }

  static void info(String message) {
    LoggingService.info(message);
  }

  static void warning(String message) {
    LoggingService.warning(message);
  }

  static void error(String message, [dynamic error]) {
    LoggingService.error(message, error);
  }
}
