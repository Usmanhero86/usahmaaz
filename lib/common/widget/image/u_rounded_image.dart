import 'package:flutter/material.dart';
import '../../../utils/constants/sizes.dart';

class URoundedImage extends StatelessWidget {
  const URoundedImage({
    super.key,
    this.fit = BoxFit.contain,
    this.width,
    this.height,
    this.border,
    this.padding,
    this.onPressed,
    this.backgroundColor,
    required this.imageUrl,
    this.applyImageRadius = true,
    this.isNetworkImage,
    this.borderRadius = USizes.md,
  });

  final double? width, height;
  final double borderRadius;
  final String imageUrl;
  final bool applyImageRadius;
  final bool? isNetworkImage;
  final BoxBorder? border;
  final Color? backgroundColor;
  final BoxFit? fit;
  final EdgeInsetsGeometry? padding;
  final VoidCallback? onPressed;

  // Auto-detect if it's a network image or asset
  bool get _isNetworkImage {
    // If explicitly set, use that value
    if (isNetworkImage != null) return isNetworkImage!;

    // Auto-detect based on the imageUrl
    return imageUrl.startsWith('http://') ||
        imageUrl.startsWith('https://') ||
        imageUrl.startsWith('www.');
  }

  bool get _isAssetImage {
    return imageUrl.startsWith('assets/');
  }

  @override
  Widget build(BuildContext context) {
    print('🖼️ URoundedImage building with URL: $imageUrl');
    print('🖼️ Auto-detected is network image: $_isNetworkImage');

    return GestureDetector(
      onTap: onPressed,
      child: Container(
        height: height,
        width: width,
        padding: padding,
        decoration: BoxDecoration(
          border: border,
          color: backgroundColor,
          borderRadius: BorderRadius.circular(borderRadius),
        ),
        child: ClipRRect(
          borderRadius: applyImageRadius
              ? BorderRadius.circular(borderRadius)
              : BorderRadius.zero,
          child: _buildImage(),
        ),
      ),
    );
  }

  Widget _buildImage() {
    if (_isNetworkImage) {
      return Image.network(
        imageUrl,
        fit: fit,
        width: width,
        height: height,
        errorBuilder: (context, error, stackTrace) {
          print('❌ Network image load error for URL: $imageUrl');
          print('❌ Error: $error');
          return _buildErrorWidget(imageUrl);
        },
        loadingBuilder: (context, child, loadingProgress) {
          if (loadingProgress == null) return child;

          final totalBytes = loadingProgress.expectedTotalBytes;
          final bytesLoaded = loadingProgress.cumulativeBytesLoaded;

          if (totalBytes != null) {
            print('📥 Loading image: ${(bytesLoaded / totalBytes * 100).toStringAsFixed(1)}%');
          }

          return Center(
            child: CircularProgressIndicator(
              value: totalBytes != null ? bytesLoaded / totalBytes : null,
            ),
          );
        },
      );
    } else if (_isAssetImage) {
      // For local assets
      return Image.asset(
        imageUrl,
        fit: fit,
        width: width,
        height: height,
        errorBuilder: (context, error, stackTrace) {
          print('❌ Asset image load error: $imageUrl');
          return _buildErrorWidget(imageUrl);
        },
      );
    } else {
      // Fallback for invalid image types
      print('❌ Unknown image type: $imageUrl');
      return _buildErrorWidget(imageUrl);
    }
  }

  Widget _buildErrorWidget(String failedUrl) {
    return Container(
      color: Colors.grey[200],
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.broken_image,
            color: Colors.grey[500],
            size: 40,
          ),
          SizedBox(height: 8),
          Text(
            'Image\nNot Found',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Colors.grey[600],
              fontSize: 10,
            ),
          ),
        ],
      ),
    );
  }
}