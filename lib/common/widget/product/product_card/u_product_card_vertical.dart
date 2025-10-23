import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import '../../../../features/shop/controller/favorite_controller.dart';
import '../../../../features/shop/models/product_model.dart';
import '../../../../features/shop/screens/product_details/product_detail_screen.dart';
import '../../../../utils/constants/colors.dart';
import '../../../../utils/constants/sizes.dart';
import '../../../../utils/helpers/helper_functions.dart';
import '../../../styles/u_shadow_style.dart';
import '../../custom_shapes/containers/u_rounded_container.dart';
import '../../icons/u_circular_icon.dart';
import '../../image/u_rounded_image.dart';
import '../../texts/u_brand_title_text_with_verified_icon.dart';
import '../../texts/u_product_price_text.dart';
import '../../texts/u_product_title_text.dart';

class UProductCardVertical extends StatefulWidget {
  const UProductCardVertical({
    super.key,
    required this.product,
  });

  final ProductModel product;

  @override
  State<UProductCardVertical> createState() => _UProductCardVerticalState();
}

class _UProductCardVerticalState extends State<UProductCardVertical> {
  @override
  Widget build(BuildContext context) {
    final dark = UHelperFunctions.isDarkMode(context);
    final FavoriteController favoriteController = Get.find<FavoriteController>();

    // Responsive calculations
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    // Calculate responsive sizes based on screen width
    final cardWidth = _calculateCardWidth(screenWidth);
    final imageHeight = _calculateImageHeight(screenHeight);
    final iconSize = _calculateIconSize(screenWidth);
    final fontSize = _calculateFontSize(screenWidth);
    final padding = _calculatePadding(screenWidth);

    return GestureDetector(
      onTap: () => Get.to(() => ProductDetailScreen(product: widget.product)),
      child: Container(
        width: cardWidth,
        padding: EdgeInsets.all(padding),
        decoration: BoxDecoration(
          boxShadow: [UShadowStyle.verticalProductShadow],
          borderRadius: BorderRadius.circular(USizes.productImageRadius),
          color: dark ? UColors.darkerGrey : UColors.white,
        ),
        child: Column(
          children: [
            //-- Thumbnail, wishlist, Button, Discount Tag
            URoundedContainer(
              height: imageHeight,
              padding: EdgeInsets.all(padding),
              backgroundColor: dark ? UColors.dark : UColors.light,
              child: Stack(
                children: [
                  // -- Thumbnail Image - Use product image
                  URoundedImage(
                    height: 200,
                    width: 200,
                    imageUrl: widget.product.firstImage,
                    applyImageRadius: true,
                    isNetworkImage: true,
                  ),

                  // -- Sale Tag (show only if there's a discount)
                  if (widget.product.cost > 50)
                    Positioned(
                      top: padding,
                      child: URoundedContainer(
                        radius: USizes.sm,
                        backgroundColor: UColors.secondary.withOpacity(0.8),
                        padding: EdgeInsets.symmetric(
                          horizontal: padding,
                          vertical: padding / 2,
                        ),
                        child: Text(
                          '25%',
                          style: Theme.of(context).textTheme.labelLarge!.apply(
                            color: Colors.black,
                            fontSizeFactor: _getTextScaleFactor(screenWidth),
                          ),
                        ),
                      ),
                    ),

                  // -- Out of Stock Overlay
                  if (widget.product.isOutOfStock)
                    Positioned.fill(
                      child: URoundedContainer(
                        backgroundColor: Colors.black54,
                        child: Center(
                          child: Text(
                            'OUT OF STOCK',
                            style: Theme.of(context).textTheme.bodyLarge!.apply(
                              color: Colors.white,
                              fontSizeFactor: _getTextScaleFactor(screenWidth),
                            ),
                          ),
                        ),
                      ),
                    ),

                  // -- Favourite Icon Button
                  Positioned(
                    top: 0,
                    right: 0,
                    child: Obx(() => UCircularIcon(
                      icon: favoriteController.isFavorite(widget.product.id)
                          ? Iconsax.heart5
                          : Iconsax.heart,
                      color: favoriteController.isFavorite(widget.product.id)
                          ? Colors.red
                          : Colors.grey,
                      size: iconSize,
                      onPressed: () => favoriteController.toggleFavorite(widget.product),
                    )),
                  ),
                ],
              ),
            ),

            SizedBox(height: USizes.spaceBtnItems / 2),

            // -- Details
            Padding(
              padding: EdgeInsets.only(left: padding),
              child: SizedBox(
                width: double.infinity,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    UProductTitleText(
                      title: widget.product.productName,
                      smallSize: screenWidth < 600,
                      maxLines: 2,
                    ),
                    SizedBox(height: USizes.spaceBtnItems / 4),
                    UBrandTitleWithVerifiedIcon(
                      title: 'Brand',
                      maxLines: 1,
                    ),
                  ],
                ),
              ),
            ),

            const Spacer(),

            // -- Price Row
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Price Section
                Expanded(
                  child: Padding(
                    padding: EdgeInsets.all(padding),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Original price if on sale
                        if (widget.product.cost > 100)
                          Text(
                            (widget.product.cost * 1.25).toStringAsFixed(2),
                            style: Theme.of(context).textTheme.labelMedium!.apply(
                              decoration: TextDecoration.lineThrough,
                              color: UColors.grey,
                              fontSizeFactor: _getTextScaleFactor(screenWidth),
                            ),
                          ),
                        // Current price
                        UProductPriceText(
                          price: widget.product.formattedPrice,
                          isLarge: screenWidth > 400,
                        ),
                      ],
                    ),
                  ),
                ),

                // -- Add to Cart Button
                Container(
                  decoration: BoxDecoration(
                    color: widget.product.isOutOfStock ? UColors.grey : UColors.dark,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(USizes.cardRadiusMd),
                      bottomRight: Radius.circular(USizes.productImageRadius),
                    ),
                  ),
                  child: SizedBox(
                    height: _calculateAddToCartButtonSize(screenWidth),
                    width: _calculateAddToCartButtonSize(screenWidth),
                    child: Center(
                      child: Icon(
                        Iconsax.add,
                        color: UColors.white,
                        size: _calculateAddToCartIconSize(screenWidth),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // Responsive calculation methods
  double _calculateCardWidth(double screenWidth) {
    if (screenWidth < 350) return 150;
    if (screenWidth < 400) return 160;
    if (screenWidth < 600) return 170;
    if (screenWidth < 900) return 180;
    return 200;
  }

  double _calculateImageHeight(double screenHeight) {
    if (screenHeight < 600) return 140;
    if (screenHeight < 700) return 160;
    if (screenHeight < 800) return 170;
    return 180; // Large screens
  }

  double _calculateIconSize(double screenWidth) {
    if (screenWidth < 350) return 28;
    if (screenWidth < 400) return 30;
    if (screenWidth < 600) return 32;
    return 34; // Large phones/tablets
  }

  double _calculateFontSize(double screenWidth) {
    if (screenWidth < 350) return 10;
    if (screenWidth < 400) return 11;
    if (screenWidth < 600) return 12;
    return 14; // Large phones/tablets
  }

  double _calculatePadding(double screenWidth) {
    if (screenWidth < 350) return 4;
    if (screenWidth < 400) return 6;
    if (screenWidth < 600) return 8;
    return USizes.sm;
  }

  double _getTextScaleFactor(double screenWidth) {
    if (screenWidth < 350) return 0.8;
    if (screenWidth < 400) return 0.9;
    if (screenWidth < 600) return 1.0;
    return 1.1;
  }
  // Add these methods to your _UProductCardVerticalState class

  double _calculateAddToCartButtonSize(double screenWidth) {
    if (screenWidth < 350) return 28;
    if (screenWidth < 400) return 30;
    if (screenWidth < 600) return 32;
    if (screenWidth < 900) return 34;
    return 36; // Tablets/desktop
  }

  double _calculateAddToCartIconSize(double screenWidth) {
    if (screenWidth < 350) return 16;
    if (screenWidth < 400) return 18;
    if (screenWidth < 600) return 20;
    if (screenWidth < 900) return 22;
    return 24; // Tablets/desktop
  }
}