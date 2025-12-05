import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import '../config/environment.dart';
import '../features/authentication/personalisation/models/user/user_model.dart';
import '../features/shop/models/brand_model.dart';
import '../features/shop/models/order_model.dart';
import '../features/shop/models/product_model.dart';
import 'auth_service.dart';
import 'cache_service.dart';
import 'logging_service.dart';

/// Exception types for better error handling
class ApiException implements Exception {
  final String message;
  final int? statusCode;
  final dynamic data;

  ApiException(this.message, {this.statusCode, this.data});

  @override
  String toString() => message;
}

class NetworkException extends ApiException {
  NetworkException(String message) : super(message);
}

class TimeoutException extends ApiException {
  TimeoutException(String message) : super(message);
}

class UnauthorizedException extends ApiException {
  UnauthorizedException(String message) : super(message, statusCode: 401);
}

/// Improved API Service with retry logic, caching, and proper error handling
class ApiServiceImproved {
  static const int maxRetries = 3;
  static const Duration retryDelay = Duration(seconds: 2);

  /// Get headers with authentication
  static Map<String, String> get _headers => AuthService.getAuthHeaders();

  /// Make HTTP request with retry logic
  static Future<http.Response> _makeRequest(
    Future<http.Response> Function() request, {
    int retryCount = 0,
  }) async {
    try {
      final response = await request().timeout(Environment.apiTimeout);
      return response;
    } on SocketException {
      if (retryCount < maxRetries) {
        LoggingService.warning(
          'Network error, retrying... (${retryCount + 1}/$maxRetries)',
        );
        await Future.delayed(retryDelay);
        return _makeRequest(request, retryCount: retryCount + 1);
      }
      throw NetworkException(
        'No internet connection. Please check your network.',
      );
    } on TimeoutException {
      if (retryCount < maxRetries) {
        LoggingService.warning(
          'Request timeout, retrying... (${retryCount + 1}/$maxRetries)',
        );
        await Future.delayed(retryDelay);
        return _makeRequest(request, retryCount: retryCount + 1);
      }
      throw TimeoutException('Request timed out. Please try again.');
    } catch (e) {
      if (retryCount < maxRetries) {
        LoggingService.warning(
          'Request failed, retrying... (${retryCount + 1}/$maxRetries)',
        );
        await Future.delayed(retryDelay);
        return _makeRequest(request, retryCount: retryCount + 1);
      }
      rethrow;
    }
  }

  /// Handle API response
  static dynamic _handleResponse(http.Response response, String endpoint) {
    LoggingService.apiResponse(response.statusCode, endpoint, response.body);

    if (response.statusCode >= 200 && response.statusCode < 300) {
      if (response.body.isEmpty) return null;
      return jsonDecode(response.body);
    }

    // Handle error responses
    final errorData = response.body.isNotEmpty ? jsonDecode(response.body) : {};
    final errorMessage =
        errorData['message'] ?? errorData['error'] ?? 'Request failed';

    switch (response.statusCode) {
      case 401:
        throw UnauthorizedException(errorMessage);
      case 404:
        throw ApiException('Resource not found', statusCode: 404);
      case 500:
        throw ApiException(
          'Server error. Please try again later.',
          statusCode: 500,
        );
      default:
        throw ApiException(
          errorMessage,
          statusCode: response.statusCode,
          data: errorData,
        );
    }
  }

  /// GET request
  static Future<dynamic> get(String endpoint, {bool useCache = false}) async {
    try {
      LoggingService.apiRequest('GET', endpoint);

      // Check cache first if enabled
      if (useCache) {
        final cached = CacheService.getCachedProducts();
        if (cached != null) {
          LoggingService.cache('Using cached data for: $endpoint');
          return cached;
        }
      }

      final response = await _makeRequest(
        () => http.get(
          Uri.parse('${Environment.apiUrl}$endpoint'),
          headers: _headers,
        ),
      );

      final data = _handleResponse(response, endpoint);

      // Cache successful responses if enabled
      if (useCache && data != null) {
        await CacheService.cacheProducts(data is List ? data : [data]);
      }

      return data;
    } catch (e, stackTrace) {
      LoggingService.apiError(endpoint, e, stackTrace);
      rethrow;
    }
  }

  /// POST request
  static Future<dynamic> post(String endpoint, dynamic body) async {
    try {
      LoggingService.apiRequest('POST', endpoint, body);

      final response = await _makeRequest(
        () => http.post(
          Uri.parse('${Environment.apiUrl}$endpoint'),
          headers: _headers,
          body: jsonEncode(body),
        ),
      );

      return _handleResponse(response, endpoint);
    } catch (e, stackTrace) {
      LoggingService.apiError(endpoint, e, stackTrace);
      rethrow;
    }
  }

  /// PUT request
  static Future<dynamic> put(String endpoint, dynamic body) async {
    try {
      LoggingService.apiRequest('PUT', endpoint, body);

      final response = await _makeRequest(
        () => http.put(
          Uri.parse('${Environment.apiUrl}$endpoint'),
          headers: _headers,
          body: jsonEncode(body),
        ),
      );

      return _handleResponse(response, endpoint);
    } catch (e, stackTrace) {
      LoggingService.apiError(endpoint, e, stackTrace);
      rethrow;
    }
  }

  /// DELETE request
  static Future<dynamic> delete(String endpoint) async {
    try {
      LoggingService.apiRequest('DELETE', endpoint);

      final response = await _makeRequest(
        () => http.delete(
          Uri.parse('${Environment.apiUrl}$endpoint'),
          headers: _headers,
        ),
      );

      return _handleResponse(response, endpoint);
    } catch (e, stackTrace) {
      LoggingService.apiError(endpoint, e, stackTrace);
      rethrow;
    }
  }

  // ==================== Authentication APIs ====================

  /// Register new user
  static Future<UserModel> register({
    required String fullName,
    required String email,
    required String password,
    required String userName,
    required String firstName,
    required String lastName,
    required String phoneNumber,
    required String role,
  }) async {
    final responseData = await post('/auth/register', {
      'fullName': fullName,
      'email': email,
      'password': password,
      'userName': userName,
      'firstName': firstName,
      'lastName': lastName,
      'phoneNumber': phoneNumber,
      'role': role,
    });

    final userData = responseData['user'] ?? responseData;

    // Save auth token if provided
    if (responseData['token'] != null) {
      await AuthService.saveToken(responseData['token']);
    }

    return UserModel.fromJson(userData);
  }

  /// Login user
  static Future<UserModel> login({
    required String email,
    required String password,
  }) async {
    final responseData = await post('/auth/login', {
      'email': email,
      'password': password,
    });

    final userData = responseData['user'] ?? responseData;

    // Save auth token if provided
    if (responseData['token'] != null) {
      await AuthService.saveToken(responseData['token']);
    }

    // Save user ID
    final userId = userData['id'] ?? userData['_id'];
    if (userId != null) {
      await AuthService.saveUserId(userId);
    }

    return UserModel.fromJson(userData);
  }

  // ==================== Product APIs ====================

  /// Get all products with caching
  static Future<List<ProductModel>> getProducts({bool useCache = true}) async {
    final responseData = await get('/products', useCache: useCache);
    final List<dynamic> products = responseData is List ? responseData : [];
    return products.map((item) => ProductModel.fromJson(item)).toList();
  }

  /// Get product by ID
  static Future<ProductModel> getProductById(String productId) async {
    final responseData = await get('/products/$productId');
    return ProductModel.fromJson(responseData);
  }

  /// Get products by category
  static Future<List<ProductModel>> getProductsByCategory(
    String category,
  ) async {
    final responseData = await get('/products?category=$category');
    final List<dynamic> products = responseData is List ? responseData : [];
    return products.map((item) => ProductModel.fromJson(item)).toList();
  }

  /// Create product
  static Future<ProductModel> createProduct({
    required String productName,
    required double cost,
    required String description,
    required String ownerId,
    required List<String> imageUrls,
    String stockStatus = 'in-stock',
  }) async {
    final responseData = await post('/products', {
      'productName': productName,
      'ownerId': ownerId,
      'cost': cost,
      'productImages': imageUrls,
      'description': description,
      'stockStatus': stockStatus,
    });

    return ProductModel.fromJson(responseData);
  }

  /// Update product
  static Future<ProductModel> updateProduct({
    required String productId,
    required String productName,
    required double cost,
    required String description,
    required List<String> imageUrls,
    String stockStatus = 'in-stock',
  }) async {
    final responseData = await put('/products/$productId', {
      'productName': productName,
      'cost': cost,
      'productImages': imageUrls,
      'description': description,
      'stockStatus': stockStatus,
    });

    return ProductModel.fromJson(responseData);
  }

  // ==================== Brand APIs ====================

  /// Get all brands with caching
  static Future<List<BrandModel>> getBrands({bool useCache = true}) async {
    final responseData = await get('/brands', useCache: useCache);
    final List<dynamic> brands = responseData is List ? responseData : [];

    if (useCache) {
      await CacheService.cacheBrands(brands);
    }

    return brands.map((item) => BrandModel.fromJson(item)).toList();
  }

  /// Get brand by ID
  static Future<BrandModel> getBrandById(String brandId) async {
    final responseData = await get('/brands/$brandId');
    return BrandModel.fromJson(responseData);
  }

  /// Create brand
  static Future<BrandModel> createBrand(String brandName) async {
    final responseData = await post('/brands', {'brandName': brandName});
    return BrandModel.fromJson(responseData);
  }

  // ==================== Order APIs ====================

  /// Get all orders
  static Future<OrderResponse> getOrders() async {
    final responseData = await get('/orders');
    return OrderResponse.fromJson(responseData);
  }

  /// Get order by ID
  static Future<OrderModel> getOrderById(String orderId) async {
    final responseData = await get('/orders/$orderId');
    return OrderModel.fromJson(responseData);
  }

  /// Get orders by status
  static Future<OrderResponse> getOrdersByStatus(
    String status, {
    int page = 1,
    int limit = 10,
  }) async {
    final responseData = await get(
      '/orders?status=$status&page=$page&limit=$limit',
    );
    return OrderResponse.fromJson(responseData);
  }

  /// Create order
  static Future<OrderModel> createOrder(Map<String, dynamic> orderData) async {
    final responseData = await post('/orders', orderData);
    return OrderModel.fromJson(responseData);
  }

  // ==================== User Profile APIs ====================

  /// Get user profile
  static Future<UserModel> getProfile() async {
    final userId = AuthService.getUserId();
    if (userId == null) {
      throw UnauthorizedException('User not logged in');
    }

    final responseData = await get('/users/$userId');
    return UserModel.fromJson(responseData);
  }

  /// Update user profile
  static Future<UserModel> updateProfile(
    Map<String, dynamic> profileData,
  ) async {
    final userId = AuthService.getUserId();
    if (userId == null) {
      throw UnauthorizedException('User not logged in');
    }

    final responseData = await put('/users/$userId', profileData);

    // Update local storage
    final updatedUser = UserModel.fromJson(responseData);

    return updatedUser;
  }

  /// Change password
  static Future<bool> changePassword(
    String currentPassword,
    String newPassword,
  ) async {
    final userId = AuthService.getUserId();
    if (userId == null) {
      throw UnauthorizedException('User not logged in');
    }

    await put('/users/$userId/password', {
      'currentPassword': currentPassword,
      'newPassword': newPassword,
    });

    return true;
  }

  /// Delete account
  static Future<bool> deleteAccount() async {
    final userId = AuthService.getUserId();
    if (userId == null) {
      throw UnauthorizedException('User not logged in');
    }

    await delete('/users/$userId');
    await AuthService.clearAuth();
    await CacheService.clearAllCache();

    return true;
  }
}
