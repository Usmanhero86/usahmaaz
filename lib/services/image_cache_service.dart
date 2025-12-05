import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get_storage/get_storage.dart';
import 'package:http/http.dart' as http;
import 'package:path_provider/path_provider.dart';
import 'logging_service.dart';

/// Service for caching images locally to improve performance
class ImageCacheService {
  // Private constructor
  ImageCacheService._();

  static final GetStorage _storage = GetStorage();
  static const String _cacheKeyPrefix = 'image_cache_';
  static const int _maxCacheSize = 100 * 1024 * 1024; // 100 MB
  static const Duration _cacheExpiration = Duration(days: 7);

  /// Get cache directory
  static Future<Directory> _getCacheDirectory() async {
    final directory = await getTemporaryDirectory();
    final cacheDir = Directory('${directory.path}/image_cache');
    if (!await cacheDir.exists()) {
      await cacheDir.create(recursive: true);
    }
    return cacheDir;
  }

  /// Generate cache key from URL
  static String _getCacheKey(String url) {
    return url.hashCode.toString();
  }

  /// Get cached image file path
  static Future<String> _getCacheFilePath(String url) async {
    final cacheDir = await _getCacheDirectory();
    final cacheKey = _getCacheKey(url);
    return '${cacheDir.path}/$cacheKey';
  }

  /// Check if image is cached and not expired
  static Future<bool> isCached(String url) async {
    try {
      final filePath = await _getCacheFilePath(url);
      final file = File(filePath);

      if (!await file.exists()) return false;

      // Check expiration
      final cacheTime = _storage.read<int>(
        '$_cacheKeyPrefix${_getCacheKey(url)}',
      );
      if (cacheTime == null) return false;

      final cachedDate = DateTime.fromMillisecondsSinceEpoch(cacheTime);
      final isExpired =
          DateTime.now().difference(cachedDate) > _cacheExpiration;

      if (isExpired) {
        await file.delete();
        _storage.remove('$_cacheKeyPrefix${_getCacheKey(url)}');
        return false;
      }

      return true;
    } catch (e) {
      LoggingService.error('Error checking cache', e);
      return false;
    }
  }

  /// Get cached image
  static Future<File?> getCachedImage(String url) async {
    try {
      if (!await isCached(url)) return null;

      final filePath = await _getCacheFilePath(url);
      final file = File(filePath);

      LoggingService.cache('Image cache hit: $url');
      return file;
    } catch (e) {
      LoggingService.error('Error getting cached image', e);
      return null;
    }
  }

  /// Cache image from URL
  static Future<File?> cacheImage(String url) async {
    try {
      LoggingService.debug('Caching image: $url');

      // Download image
      final response = await http.get(Uri.parse(url));
      if (response.statusCode != 200) {
        LoggingService.warning(
          'Failed to download image: ${response.statusCode}',
        );
        return null;
      }

      // Save to cache
      final filePath = await _getCacheFilePath(url);
      final file = File(filePath);
      await file.writeAsBytes(response.bodyBytes);

      // Save cache timestamp
      await _storage.write(
        '$_cacheKeyPrefix${_getCacheKey(url)}',
        DateTime.now().millisecondsSinceEpoch,
      );

      LoggingService.cache('Image cached: $url');
      return file;
    } catch (e) {
      LoggingService.error('Error caching image', e);
      return null;
    }
  }

  /// Get image (from cache or download)
  static Future<File?> getImage(String url) async {
    // Try to get from cache first
    final cachedImage = await getCachedImage(url);
    if (cachedImage != null) return cachedImage;

    // Download and cache
    return await cacheImage(url);
  }

  /// Clear expired cache
  static Future<void> clearExpiredCache() async {
    try {
      final cacheDir = await _getCacheDirectory();
      final files = await cacheDir.list().toList();

      int deletedCount = 0;
      for (final file in files) {
        if (file is File) {
          final cacheKey = file.path.split('/').last;
          final cacheTime = _storage.read<int>('$_cacheKeyPrefix$cacheKey');

          if (cacheTime == null) {
            await file.delete();
            deletedCount++;
            continue;
          }

          final cachedDate = DateTime.fromMillisecondsSinceEpoch(cacheTime);
          final isExpired =
              DateTime.now().difference(cachedDate) > _cacheExpiration;

          if (isExpired) {
            await file.delete();
            _storage.remove('$_cacheKeyPrefix$cacheKey');
            deletedCount++;
          }
        }
      }

      LoggingService.cache('Cleared $deletedCount expired images');
    } catch (e) {
      LoggingService.error('Error clearing expired cache', e);
    }
  }

  /// Clear all cache
  static Future<void> clearAllCache() async {
    try {
      final cacheDir = await _getCacheDirectory();
      if (await cacheDir.exists()) {
        await cacheDir.delete(recursive: true);
      }

      // Clear storage entries
      final keys = _storage.getKeys().where(
        (key) => key.startsWith(_cacheKeyPrefix),
      );
      for (final key in keys) {
        _storage.remove(key);
      }

      LoggingService.cache('Cleared all image cache');
    } catch (e) {
      LoggingService.error('Error clearing all cache', e);
    }
  }

  /// Get cache size
  static Future<int> getCacheSize() async {
    try {
      final cacheDir = await _getCacheDirectory();
      if (!await cacheDir.exists()) return 0;

      int totalSize = 0;
      final files = await cacheDir.list().toList();

      for (final file in files) {
        if (file is File) {
          totalSize += await file.length();
        }
      }

      return totalSize;
    } catch (e) {
      LoggingService.error('Error getting cache size', e);
      return 0;
    }
  }

  /// Check if cache size exceeds limit and clear if needed
  static Future<void> manageCacheSize() async {
    try {
      final cacheSize = await getCacheSize();

      if (cacheSize > _maxCacheSize) {
        LoggingService.warning(
          'Cache size exceeded limit: ${cacheSize / (1024 * 1024)} MB',
        );
        await clearExpiredCache();

        // If still too large, clear all
        final newSize = await getCacheSize();
        if (newSize > _maxCacheSize) {
          await clearAllCache();
        }
      }
    } catch (e) {
      LoggingService.error('Error managing cache size', e);
    }
  }
}

/// Cached network image widget
class CachedNetworkImageWidget extends StatelessWidget {
  final String imageUrl;
  final double? width;
  final double? height;
  final BoxFit fit;
  final Widget? placeholder;
  final Widget? errorWidget;

  const CachedNetworkImageWidget({
    Key? key,
    required this.imageUrl,
    this.width,
    this.height,
    this.fit = BoxFit.cover,
    this.placeholder,
    this.errorWidget,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<File?>(
      future: ImageCacheService.getImage(imageUrl),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return placeholder ??
              Container(
                width: width,
                height: height,
                color: Colors.grey[300],
                child: const Center(child: CircularProgressIndicator()),
              );
        }

        if (snapshot.hasError || snapshot.data == null) {
          return errorWidget ??
              Container(
                width: width,
                height: height,
                color: Colors.grey[300],
                child: const Icon(Icons.error),
              );
        }

        return Image.file(
          snapshot.data!,
          width: width,
          height: height,
          fit: fit,
        );
      },
    );
  }
}
