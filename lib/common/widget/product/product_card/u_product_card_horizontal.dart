import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:iconsax/iconsax.dart';
import '../../../../providers/favorite_provider.dart';
import '../../../../features/shop/models/product_model.dart';
import '../../../../features/shop/screens/product_details/product_detail_screen.dart';
import '../../../../utils/constants/colors.dart';
import '../../../../utils/constants/sizes.dart';
import '../../../../utils/helpers/helper_functions.dart';
import '../../custom_shapes/containers/u_rounded_container.dart';
import '../../icons/u_circular_icon.dart';
import '../../image/u_rounded_image.dart';
import '../../texts/u_brand_title_text_with_verified_icon.dart';
import '../../texts/u_product_price_text.dart';
import '../../texts/u_product_title_text.dart';

class UProductCardHorizontal extends StatefulWidget {
  const UProductCardHorizontal({
    super.key,
    this.product,
    this.imageUrl = 'assets/images/placeholder.jpg',
    this.title = 'Product Name',
    this.brand = 'Brand',
    this.price = '\$0.00',
    this.onTap,
    this.showSaleTag = false,
  });

  final ProductModel? product;
  final String imageUrl;
  final String title;
  final String brand;
  final String price;
  final VoidCallback? onTap;
  final bool showSaleTag;

  @override
  State<UProductCardHorizontal> createState() => _UProductCardHorizontalState();
}

class _UProductCardHorizontalState extends State<UProductCardHorizontal> {
  @override
  Widget build(BuildContext context) {
    final dark = UHelperFunctions.isDarkMode(context);

    // Use product data if available, otherwise use provided parameters
    final productName = widget.product?.productName ?? widget.title;
    final brandName = widget.product?.brand?.brandName ?? widget.brand;
    final priceText = widget.product?.formattedPrice ?? widget.price;
    final imageUrl = widget.product?.firstImage ?? widget.imageUrl;
    final isOutOfStock = widget.product?.isOutOfStock ?? false;

    // Check if we should show sale tag - FIXED NULL CHECK
    final bool shouldShowSaleTag = widget.product != null
        ? (widget.product!.cost > 50)
        : widget.showSaleTag;

    // Responsive calculations
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    // Calculate responsive sizes
    final cardHeight = _calculateCardHeight(screenHeight);
    final imageSize = _calculateImageSize(screenWidth);
    final iconSize = _calculateIconSize(screenWidth);
    final padding = _calculatePadding(screenWidth);

    return GestureDetector(
      onTap:
          widget.onTap ??
          () {
            if (widget.product != null) {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => ProductDetailScreen(product: widget.product!),
                ),
              );
            }
          },
      child: URoundedContainer(
        width: 280,
        height: cardHeight,
        padding: EdgeInsets.all(padding),
        radius: 20, // Main container border radius
        backgroundColor: dark ? UColors.darkerGrey : UColors.lightContainer,
        child: Row(
          children: [
            // Thumbnail Container
            URoundedContainer(
              height: cardHeight - (padding * 2),
              width: imageSize,
              padding: EdgeInsets.zero,
              radius: 20,
              backgroundColor: dark ? UColors.dark : UColors.light,
              child: Stack(
                children: [
                  // Image - Make it fill the container
                  ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: URoundedImage(
                      width: double.infinity,
                      height: double.infinity,
                      imageUrl: imageUrl,
                      applyImageRadius: false,
                      isNetworkImage: true,
                      fit: BoxFit.cover,
                    ),
                  ),

                  // Sale Tag
                  if (shouldShowSaleTag)
                    Positioned(
                      top: 8,
                      left: 8,
                      child: URoundedContainer(
                        radius: USizes.sm,
                        backgroundColor: UColors.secondary.withValues(
                          alpha: 0.9,
                        ),
                        padding: EdgeInsets.symmetric(
                          horizontal: 6,
                          vertical: 2,
                        ),
                        child: Text(
                          '25%',
                          style: Theme.of(
                            context,
                          ).textTheme.labelSmall!.apply(color: Colors.black),
                        ),
                      ),
                    ),

                  // Out of Stock Overlay
                  if (isOutOfStock)
                    Positioned.fill(
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.black54,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Center(
                          child: Text(
                            'OUT OF STOCK',
                            style: Theme.of(
                              context,
                            ).textTheme.labelSmall!.apply(color: Colors.white),
                            textAlign: TextAlign.center,
                          ),
                        ),
                      ),
                    ),

                  // Favourite Icon Button (only show if product is provided)
                  if (widget.product != null)
                    Positioned(
                      top: 8,
                      right: 8,
                      child: Consumer<FavoriteProvider>(
                        builder: (context, favoriteController, child) =>
                            UCircularIcon(
                              height: 30,
                              width: 30,
                              icon:
                                  favoriteController.isFavorite(
                                    widget.product!.id,
                                  )
                                  ? Iconsax.heart5
                                  : Iconsax.heart,
                              color:
                                  favoriteController.isFavorite(
                                    widget.product!.id,
                                  )
                                  ? Colors.red
                                  : Colors.grey,
                              size: iconSize,
                              onPressed: () => favoriteController
                                  .toggleFavorite(widget.product!),
                            ),
                      ),
                    ),
                ],
              ),
            ),

            SizedBox(width: padding),

            // Details Section
            Expanded(
              child: Padding(
                padding: EdgeInsets.only(top: padding, bottom: padding),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Product Info
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        UProductTitleText(
                          title: productName,
                          smallSize: true,
                          maxLines: 2,
                        ),
                        SizedBox(height: USizes.spaceBtnItems / 4),
                        UBrandTitleWithVerifiedIcon(title: brandName),
                      ],
                    ),

                    // Price and Add to Cart
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        // Price Section
                        Flexible(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              UProductPriceText(
                                price: priceText,
                                isLarge: false,
                              ),
                              SizedBox(height: 4),
                              Text(
                                _getPriceCategory(widget.product?.cost ?? 0),
                                style: Theme.of(context).textTheme.labelSmall!
                                    .apply(color: UColors.darkGrey),
                              ),
                            ],
                          ),
                        ),

                        SizedBox(width: 8),

                        // Add to Cart Button
                        Container(
                          decoration: BoxDecoration(
                            color: isOutOfStock ? UColors.grey : UColors.dark,
                            borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(USizes.cardRadiusMd),
                              bottomRight: Radius.circular(20),
                            ),
                          ),
                          child: SizedBox(
                            width: _calculateAddToCartButtonSize(screenWidth),
                            height: _calculateAddToCartButtonSize(screenWidth),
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
            ),
          ],
        ),
      ),
    );
  }

  // Helper method for price category
  String _getPriceCategory(double cost) {
    if (cost < 30) return 'Budget';
    if (cost < 100) return 'Standard';
    if (cost < 200) return 'Premium';
    return 'Luxury';
  }

  // Responsive calculation methods
  double _calculateCardHeight(double screenHeight) {
    if (screenHeight < 600) return 120;
    if (screenHeight < 700) return 130;
    if (screenHeight < 800) return 140;
    return 150;
  }

  double _calculateImageSize(double screenWidth) {
    if (screenWidth < 350) return 80;
    if (screenWidth < 400) return 90;
    if (screenWidth < 600) return 100;
    return 110;
  }

  double _calculateIconSize(double screenWidth) {
    if (screenWidth < 350) return 20;
    if (screenWidth < 400) return 22;
    if (screenWidth < 600) return 24;
    return 26;
  }

  double _calculatePadding(double screenWidth) {
    if (screenWidth < 350) return 6;
    if (screenWidth < 400) return 8;
    return USizes.sm;
  }

  double _getTextScaleFactor(double screenWidth) {
    if (screenWidth < 350) return 0.8;
    if (screenWidth < 400) return 0.9;
    return 1.0;
  }

  double _calculateAddToCartButtonSize(double screenWidth) {
    if (screenWidth < 350) return 28;
    if (screenWidth < 400) return 30;
    if (screenWidth < 600) return 32;
    return 34;
  }

  double _calculateAddToCartIconSize(double screenWidth) {
    if (screenWidth < 350) return 16;
    if (screenWidth < 400) return 18;
    if (screenWidth < 600) return 20;
    return 22;
  }
}
