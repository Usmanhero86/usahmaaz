import 'package:get_storage/get_storage.dart';
import 'logging_service.dart';

/// Service for managing authentication tokens and headers
class AuthService {
  // Private constructor
  AuthService._();

  static final GetStorage _storage = GetStorage();

  // Storage keys
  static const String _tokenKey = 'auth_token';
  static const String _refreshTokenKey = 'refresh_token';
  static const String _userIdKey = 'userId';
  static const String _userEmailKey = 'userEmail';

  /// Save authentication token
  static Future<void> saveToken(String token) async {
    await _storage.write(_tokenKey, token);
    LoggingService.auth('Token saved');
  }

  /// Get authentication token
  static String? getToken() {
    return _storage.read<String>(_tokenKey);
  }

  /// Save refresh token
  static Future<void> saveRefreshToken(String refreshToken) async {
    await _storage.write(_refreshTokenKey, refreshToken);
    LoggingService.auth('Refresh token saved');
  }

  /// Get refresh token
  static String? getRefreshToken() {
    return _storage.read<String>(_refreshTokenKey);
  }

  /// Check if user is authenticated
  static bool isAuthenticated() {
    final token = getToken();
    return token != null && token.isNotEmpty;
  }

  /// Get authentication headers
  static Map<String, String> getAuthHeaders() {
    final token = getToken();
    final headers = <String, String>{
      'Content-Type': 'application/json',
      'Accept': 'application/json',
    };

    if (token != null && token.isNotEmpty) {
      headers['Authorization'] = 'Bearer $token';
    }

    return headers;
  }

  /// Clear all authentication data
  static Future<void> clearAuth() async {
    await _storage.remove(_tokenKey);
    await _storage.remove(_refreshTokenKey);
    LoggingService.auth('Authentication cleared');
  }

  /// Save user ID
  static Future<void> saveUserId(String userId) async {
    await _storage.write(_userIdKey, userId);
  }

  /// Get user ID
  static String? getUserId() {
    return _storage.read<String>(_userIdKey);
  }

  /// Save user email
  static Future<void> saveUserEmail(String email) async {
    await _storage.write(_userEmailKey, email);
  }

  /// Get user email
  static String? getUserEmail() {
    return _storage.read<String>(_userEmailKey);
  }
}
