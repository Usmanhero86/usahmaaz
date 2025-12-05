import 'package:flutter/material.dart';
import '../../../utils/constants/enums.dart';
import '../../../utils/constants/image_strings.dart';
import '../../../utils/constants/sizes.dart';
import '../custom_shapes/containers/u_rounded_container.dart';
import '../image/u_circular_image.dart';
import '../texts/u_brand_title_text_with_verified_icon.dart';

class UBrandCard extends StatelessWidget {
  const UBrandCard({
    super.key,
    this.onTap,
    this.showBorder = false,
    this.title,
    this.productsNo,
    this.image,
  });

  final bool showBorder;
  final String? title;
  final String? productsNo;
  final String? image;
  final void Function()? onTap;

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    return GestureDetector(
      onTap: onTap,
      child: URoundedContainer(
        padding: EdgeInsets.all(screenWidth < 600 ? USizes.xs : USizes.sm),
        showBorder: showBorder,
        backgroundColor: Colors.grey.shade50,
        child: Row(
          children: [
            /// -- Brand Icon
            Flexible(
              child: UCircularImage(
                isNetworkImage: _getBrandImage(title).startsWith('http'),
                image: _getBrandImage(title),
                backgroundColor: Colors.transparent,
                width: screenWidth < 600 ? 40 : 56,
                height: screenWidth < 600 ? 40 : 56,
              ),
            ),
            SizedBox(
              width: screenWidth < 600
                  ? USizes.spaceBtnItems / 3
                  : USizes.spaceBtnItems / 2,
            ),

            //--- Text
            Expanded(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  UBrandTitleWithVerifiedIcon(
                    title: title ?? 'Brand',
                    brandTextSize: screenWidth < 600
                        ? TextSizes.medium
                        : TextSizes.large,
                  ),
                  Text(
                    productsNo ?? '0 Products',
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.labelMedium,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Get brand image based on brand name
  // Get brand image based on brand name - using your actual product images
  String _getBrandImage(String? brandName) {
    if (brandName == null) return UImages.clothIcon;

    final brandImages = {
      // Your actual brands with real product images from your API
      'Caps':
          'https://res.cloudinary.com/db3zxbxwh/image/upload/v1761732851/c15_vnlgas.jpg',
      'BedSheets':
          'https://res.cloudinary.com/db3zxbxwh/image/upload/v1761729501/bed12_frmwkf.jpg',
      'Incense':
          'https://res.cloudinary.com/db3zxbxwh/image/upload/v1761324860/i7_onoxco.jpg',

      // Common variations
      'caps':
          'https://res.cloudinary.com/db3zxbxwh/image/upload/v1761732851/c15_vnlgas.jpg',
      'bedsheets':
          'https://res.cloudinary.com/db3zxbxwh/image/upload/v1761729501/bed12_frmwkf.jpg',
      'incense':
          'https://res.cloudinary.com/db3zxbxwh/image/upload/v1761324860/i7_onoxco.jpg',
    };

    // Try exact match first
    if (brandImages.containsKey(brandName)) {
      return brandImages[brandName]!;
    }

    // Try case-insensitive match
    final normalizedName = brandName.toLowerCase().trim();
    for (final entry in brandImages.entries) {
      if (entry.key.toLowerCase() == normalizedName) {
        return entry.value;
      }
    }

    // Try partial matching
    if (normalizedName.contains('cap')) {
      return 'https://res.cloudinary.com/db3zxbxwh/image/upload/v1761732851/c15_vnlgas.jpg';
    }
    if (normalizedName.contains('bed') || normalizedName.contains('sheet')) {
      return 'https://res.cloudinary.com/db3zxbxwh/image/upload/v1761729501/bed12_frmwkf.jpg';
    }
    if (normalizedName.contains('incense')) {
      return 'https://res.cloudinary.com/db3zxbxwh/image/upload/v1761324860/i7_onoxco.jpg';
    }

    // Default fallback
    return UImages.clothIcon;
  }
}
