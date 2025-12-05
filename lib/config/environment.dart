/// Environment configuration for the application
/// This file manages environment-specific settings like API URLs and credentials
class Environment {
  // Private constructor to prevent instantiation
  Environment._();

  /// Current environment mode
  static const String _environment = String.fromEnvironment(
    'ENV',
    defaultValue: 'development',
  );

  /// Check if running in production
  static bool get isProduction => _environment == 'production';

  /// Check if running in development
  static bool get isDevelopment => _environment == 'development';

  /// Check if running in staging
  static bool get isStaging => _environment == 'staging';

  /// API Configuration
  static const String _devApiUrl = 'https://task5-node.onrender.com';
  static const String _stagingApiUrl =
      'https://task5-node.onrender.com'; // Update when available
  static const String _prodApiUrl =
      'https://task5-node.onrender.com'; // Update when available

  /// Get the appropriate API URL based on environment
  static String get apiUrl {
    switch (_environment) {
      case 'production':
        return _prodApiUrl;
      case 'staging':
        return _stagingApiUrl;
      default:
        return _devApiUrl;
    }
  }

  /// Cloudinary Configuration
  static const String _devCloudinaryName = String.fromEnvironment(
    'CLOUDINARY_NAME',
    defaultValue: 'Cloudinary', // Replace with your actual cloud name
  );

  static const String _devCloudinaryApiKey = String.fromEnvironment(
    'CLOUDINARY_API_KEY',
    defaultValue: '', // Add your API key
  );

  static const String _devCloudinaryApiSecret = String.fromEnvironment(
    'CLOUDINARY_API_SECRET',
    defaultValue: '', // Add your API secret
  );

  /// Get Cloudinary cloud name
  static String get cloudinaryName => _devCloudinaryName;

  /// Get Cloudinary API key
  static String get cloudinaryApiKey => _devCloudinaryApiKey;

  /// Get Cloudinary API secret
  static String get cloudinaryApiSecret => _devCloudinaryApiSecret;

  /// API Timeout Configuration
  static const Duration apiTimeout = Duration(seconds: 30);
  static const Duration connectTimeout = Duration(seconds: 15);

  /// Logging Configuration
  static bool get enableLogging => !isProduction;

  /// Cache Configuration
  static const Duration cacheExpiration = Duration(hours: 24);

  /// Pagination Configuration
  static const int defaultPageSize = 20;
  static const int maxPageSize = 100;
}
