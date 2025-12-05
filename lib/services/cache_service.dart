import 'dart:convert';
import 'package:get_storage/get_storage.dart';
import '../config/environment.dart';
import 'logging_service.dart';

/// Service for managing cached data with expiration
class CacheService {
  // Private constructor
  CacheService._();

  static final GetStorage _storage = GetStorage();

  // Cache keys
  static const String _productsKey = 'cached_products';
  static const String _brandsKey = 'cached_brands';
  static const String _ordersKey = 'cached_orders';

  /// Cache data with expiration timestamp
  static Future<void> _cacheData(String key, dynamic data) async {
    final cacheData = {
      'data': data,
      'timestamp': DateTime.now().millisecondsSinceEpoch,
    };
    await _storage.write(key, jsonEncode(cacheData));
    LoggingService.cache('Cached: $key');
  }

  /// Get cached data if not expired
  static dynamic _getCachedData(String key) {
    final cachedString = _storage.read<String>(key);
    if (cachedString == null) return null;

    try {
      final cacheData = jsonDecode(cachedString);
      final timestamp = cacheData['timestamp'] as int;
      final cachedTime = DateTime.fromMillisecondsSinceEpoch(timestamp);

      // Check if cache is expired
      if (DateTime.now().difference(cachedTime) > Environment.cacheExpiration) {
        LoggingService.cache('Cache expired: $key');
        _storage.remove(key);
        return null;
      }

      LoggingService.cache('Cache hit: $key');
      return cacheData['data'];
    } catch (e) {
      LoggingService.error('Cache read error: $key', e);
      return null;
    }
  }

  /// Cache products
  static Future<void> cacheProducts(List<dynamic> products) async {
    await _cacheData(_productsKey, products);
  }

  /// Get cached products
  static List<dynamic>? getCachedProducts() {
    final data = _getCachedData(_productsKey);
    return data != null ? List<dynamic>.from(data) : null;
  }

  /// Cache brands
  static Future<void> cacheBrands(List<dynamic> brands) async {
    await _cacheData(_brandsKey, brands);
  }

  /// Get cached brands
  static List<dynamic>? getCachedBrands() {
    final data = _getCachedData(_brandsKey);
    return data != null ? List<dynamic>.from(data) : null;
  }

  /// Cache orders
  static Future<void> cacheOrders(List<dynamic> orders) async {
    await _cacheData(_ordersKey, orders);
  }

  /// Get cached orders
  static List<dynamic>? getCachedOrders() {
    final data = _getCachedData(_ordersKey);
    return data != null ? List<dynamic>.from(data) : null;
  }

  /// Clear specific cache
  static Future<void> clearCache(String key) async {
    await _storage.remove(key);
    LoggingService.cache('Cleared: $key');
  }

  /// Clear all cache
  static Future<void> clearAllCache() async {
    await _storage.remove(_productsKey);
    await _storage.remove(_brandsKey);
    await _storage.remove(_ordersKey);
    LoggingService.cache('Cleared all cache');
  }
}
