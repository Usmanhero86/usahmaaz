import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import '../config/environment.dart';
import 'logging_service.dart';

/// Service for uploading images to Cloudinary
class CloudinaryService {
  // Private constructor
  CloudinaryService._();

  static String get _cloudName => Environment.cloudinaryName;
  static const String _uploadPreset = 'usahmaaz_mobile_upload';

  /// Upload single image to Cloudinary
  static Future<Map<String, dynamic>?> uploadImage(File imageFile) async {
    try {
      LoggingService.info('Uploading image to Cloudinary');

      final uri = Uri.parse(
        'https://api.cloudinary.com/v1_1/$_cloudName/image/upload',
      );

      var request = http.MultipartRequest('POST', uri)
        ..fields['upload_preset'] = _uploadPreset
        ..files.add(await http.MultipartFile.fromPath('file', imageFile.path));

      final response = await request.send();
      final responseData = await response.stream.bytesToString();
      final jsonResponse = json.decode(responseData);

      if (response.statusCode == 200) {
        LoggingService.info('Image uploaded successfully to Cloudinary');
        return {
          'url': jsonResponse['secure_url'],
          'public_id': jsonResponse['public_id'],
          'format': jsonResponse['format'],
          'bytes': jsonResponse['bytes'],
        };
      } else {
        final errorMessage =
            jsonResponse['error']?['message'] ?? 'Upload failed';
        LoggingService.error('Cloudinary upload failed: $errorMessage');
        return null;
      }
    } catch (e, stackTrace) {
      LoggingService.error('Cloudinary upload error', e, stackTrace);
      return null;
    }
  }

  /// Upload multiple images to Cloudinary
  static Future<List<String>> uploadMultipleImages(
    List<File> imageFiles,
  ) async {
    LoggingService.info('Uploading ${imageFiles.length} images to Cloudinary');

    final List<String> imageUrls = [];

    for (final imageFile in imageFiles) {
      final result = await uploadImage(imageFile);
      if (result != null && result['url'] != null) {
        imageUrls.add(result['url'] as String);
      }
      // Small delay to avoid rate limiting
      await Future.delayed(const Duration(milliseconds: 500));
    }

    LoggingService.info(
      'Uploaded ${imageUrls.length}/${imageFiles.length} images to Cloudinary',
    );
    return imageUrls;
  }

  /// Delete image from Cloudinary
  static Future<bool> deleteImage(String publicId) async {
    try {
      LoggingService.info('Deleting image from Cloudinary: $publicId');

      final uri = Uri.parse(
        'https://api.cloudinary.com/v1_1/$_cloudName/image/destroy',
      );

      final response = await http.post(
        uri,
        body: {
          'public_id': publicId,
          'api_key': Environment.cloudinaryApiKey,
          'timestamp': DateTime.now().millisecondsSinceEpoch.toString(),
        },
      );

      if (response.statusCode == 200) {
        LoggingService.info('Image deleted successfully from Cloudinary');
        return true;
      } else {
        LoggingService.error('Failed to delete image from Cloudinary');
        return false;
      }
    } catch (e, stackTrace) {
      LoggingService.error(
        'Error deleting image from Cloudinary',
        e,
        stackTrace,
      );
      return false;
    }
  }

  /// Get optimized image URL with transformations
  static String getOptimizedImageUrl(
    String imageUrl, {
    int? width,
    int? height,
    String quality = 'auto',
    String format = 'auto',
  }) {
    // Extract public ID from URL
    final uri = Uri.parse(imageUrl);
    final pathSegments = uri.pathSegments;

    if (pathSegments.length < 3) return imageUrl;

    final uploadIndex = pathSegments.indexOf('upload');
    if (uploadIndex == -1) return imageUrl;

    // Build transformation string
    final transformations = <String>[];
    if (width != null) transformations.add('w_$width');
    if (height != null) transformations.add('h_$height');
    transformations.add('q_$quality');
    transformations.add('f_$format');

    final transformation = transformations.join(',');

    // Rebuild URL with transformations
    final newPathSegments = List<String>.from(pathSegments);
    newPathSegments.insert(uploadIndex + 1, transformation);

    return Uri(
      scheme: uri.scheme,
      host: uri.host,
      pathSegments: newPathSegments,
    ).toString();
  }
}
