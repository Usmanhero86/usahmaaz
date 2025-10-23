import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;

class CloudinaryService {
  static const String _cloudName = 'your_cloud_name_here';
  static const String _uploadPreset = 'usahmaaz_mobile_upload';

  static Future<Map<String, dynamic>?> uploadImage(File imageFile) async {
    try {
      print('🔄 Uploading image to Cloudinary...');

      final uri = Uri.parse('https://api.cloudinary.com/v1_1/$_cloudName/image/upload');

      var request = http.MultipartRequest('POST', uri)
        ..fields['upload_preset'] = _uploadPreset
        ..files.add(await http.MultipartFile.fromPath(
          'file',
          imageFile.path,
        ));

      final response = await request.send();
      final responseData = await response.stream.bytesToString();
      final jsonResponse = json.decode(responseData);

      if (response.statusCode == 200) {
        print('✅ Image uploaded successfully to Cloudinary');
        return {
          'url': jsonResponse['secure_url'],
          'public_id': jsonResponse['public_id'],
          'format': jsonResponse['format'],
          'bytes': jsonResponse['bytes'],
        };
      } else {
        print('❌ Cloudinary upload failed: ${jsonResponse['error']['message']}');
        return null;
      }
    } catch (e) {
      print('❌ Cloudinary upload error: $e');
      return null;
    }
  }

  static Future<List<String>> uploadMultipleImages(List<File> imageFiles) async {
    print('🔄 Uploading ${imageFiles.length} images to Cloudinary...');

    final List<String> imageUrls = [];

    for (final imageFile in imageFiles) {
      final result = await uploadImage(imageFile);
      if (result != null && result['url'] != null) {
        imageUrls.add(result['url'] as String);
      }
      await Future.delayed(Duration(milliseconds: 500));
    }

    print('✅ Uploaded ${imageUrls.length} images to Cloudinary');
    return imageUrls;
  }
}