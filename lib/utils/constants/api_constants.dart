/// API Constants for the application
/// Store API keys and other sensitive data here
/// For production, use environment variables instead of hardcoded values
class ApiConstants {
  // Private constructor to prevent instantiation
  ApiConstants._();

  /// Payment Gateway API Keys
  /// TODO: Move these to environment variables for production
  static const String paystackPublicKey =
      'pk_test_xxxxxxxxxxxxx'; // Replace with actual key
  static const String paystackSecretKey =
      'sk_test_xxxxxxxxxxxxx'; // Replace with actual key

  /// Cloudinary Configuration
  /// These should be loaded from environment variables
  static const String cloudinaryCloudName =
      'your_cloud_name'; // Replace with actual cloud name
  static const String cloudinaryApiKey =
      'your_api_key'; // Replace with actual API key
  static const String cloudinaryApiSecret =
      'your_api_secret'; // Replace with actual API secret

  /// API Endpoints (if needed for specific integrations)
  static const String paystackBaseUrl = 'https://api.paystack.co';
  static const String paystackInitializeUrl =
      '$paystackBaseUrl/transaction/initialize';
  static const String paystackVerifyUrl = '$paystackBaseUrl/transaction/verify';

  /// Other API Keys
  static const String googleMapsApiKey =
      'your_google_maps_key'; // For address/location features

  /// Feature Flags
  static const bool enablePaymentIntegration =
      false; // Enable when payment is configured
  static const bool enablePushNotifications =
      false; // Enable when FCM is configured

  /// API Version
  static const String apiVersion = 'v1';
}
