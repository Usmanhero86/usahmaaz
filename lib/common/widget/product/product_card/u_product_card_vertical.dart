import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:iconsax/iconsax.dart';
import '../../../../features/shop/models/product_model.dart';
import '../../../../features/shop/screens/product_details/product_detail_screen.dart';
import '../../../../utils/constants/colors.dart';
import '../../../../utils/constants/sizes.dart';
import '../../../../utils/helpers/helper_functions.dart';
import '../../../../providers/favorite_provider.dart';
import '../../../styles/u_shadow_style.dart';
import '../../custom_shapes/containers/u_rounded_container.dart';
import '../../icons/u_circular_icon.dart';
import '../../texts/u_brand_title_text_with_verified_icon.dart';
import '../../texts/u_product_price_text.dart';
import '../../texts/u_product_title_text.dart';

class UProductCardVertical extends StatefulWidget {
  const UProductCardVertical({super.key, required this.product});

  final ProductModel product;

  @override
  State<UProductCardVertical> createState() => _UProductCardVerticalState();
}

class _UProductCardVerticalState extends State<UProductCardVertical> {
  @override
  Widget build(BuildContext context) {
    final dark = UHelperFunctions.isDarkMode(context);

    // Responsive calculations
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    final cardWidth = _calculateCardWidth(screenWidth);
    final imageHeight = _calculateImageHeight(screenHeight);
    final iconSize = _calculateIconSize(screenWidth);
    final padding = _calculatePadding(screenWidth);

    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => ProductDetailScreen(product: widget.product),
          ),
        );
      },
      child: Container(
        width: cardWidth,
        constraints: BoxConstraints(minHeight: 280),
        padding: EdgeInsets.all(padding),
        decoration: BoxDecoration(
          boxShadow: [UShadowStyle.verticalProductShadow],
          borderRadius: BorderRadius.circular(USizes.productImageRadius),
          color: dark ? UColors.darkerGrey : UColors.white,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            //-- Thumbnail Section
            URoundedContainer(
              height: imageHeight,
              padding: EdgeInsets.all(padding),
              backgroundColor: dark ? UColors.dark : UColors.light,
              child: Stack(
                children: [
                  // Thumbnail Image
                  ClipRRect(
                    borderRadius: BorderRadius.circular(
                      USizes.productImageRadius,
                    ),
                    child: Image.network(
                      widget.product.firstImage,
                      height: double.infinity,
                      width: double.infinity,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          color: UColors.grey,
                          child: Icon(Icons.error, color: UColors.white),
                        );
                      },
                      loadingBuilder: (context, child, loadingProgress) {
                        if (loadingProgress == null) return child;
                        return Container(
                          color: UColors.light,
                          child: Center(
                            child: CircularProgressIndicator(
                              value: loadingProgress.expectedTotalBytes != null
                                  ? loadingProgress.cumulativeBytesLoaded /
                                        loadingProgress.expectedTotalBytes!
                                  : null,
                            ),
                          ),
                        );
                      },
                    ),
                  ),

                  // Sale Tag
                  if (widget.product.cost > 50)
                    Positioned(
                      top: 4,
                      left: 4,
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
                  if (widget.product.isOutOfStock)
                    Positioned.fill(
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.black54,
                          borderRadius: BorderRadius.circular(
                            USizes.productImageRadius,
                          ),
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

                  // Favourite Icon Button
                  Positioned(
                    top: 4,
                    right: 4,
                    child: Consumer<FavoriteProvider>(
                      builder: (context, favoriteProvider, child) {
                        final isFavorite = favoriteProvider.isFavorite(
                          widget.product.id,
                        );
                        return UCircularIcon(
                          icon: isFavorite ? Iconsax.heart5 : Iconsax.heart,
                          color: isFavorite ? Colors.red : Colors.grey,
                          size: iconSize,
                          onPressed: () =>
                              favoriteProvider.toggleFavorite(widget.product),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: USizes.spaceBtnItems / 2),

            // Product Details Section
            Expanded(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  UProductTitleText(
                    title: widget.product.productName,
                    smallSize: true,
                    maxLines: 2,
                  ),
                  SizedBox(height: 4),
                  UBrandTitleWithVerifiedIcon(
                    title: widget.product.brand?.brandName ?? 'Generic',
                    maxLines: 1,
                  ),
                ],
              ),
            ),

            SizedBox(height: USizes.spaceBtnItems / 2),

            // Price and Add to Cart Section
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                // Price Information
                Expanded(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (_hasDiscount(widget.product))
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '\$${(widget.product.cost * 1.25).toStringAsFixed(2)}',
                              style: Theme.of(context).textTheme.bodySmall!
                                  .apply(
                                    decoration: TextDecoration.lineThrough,
                                    color: UColors.grey,
                                  ),
                            ),
                            SizedBox(height: 2),
                            Container(
                              padding: EdgeInsets.symmetric(
                                horizontal: 4,
                                vertical: 1,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.red,
                                borderRadius: BorderRadius.circular(2),
                              ),
                              child: Text(
                                '25% OFF',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 8,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
                        ),
                      SizedBox(height: 2),
                      UProductPriceText(
                        price: '\$${widget.product.cost.toStringAsFixed(2)}',
                        isLarge: screenWidth > 400,
                      ),
                      Text(
                        _getPriceCategory(widget.product.cost),
                        style: Theme.of(
                          context,
                        ).textTheme.labelSmall!.apply(color: UColors.darkGrey),
                      ),
                      if (screenWidth > 400)
                        Padding(
                          padding: EdgeInsets.only(top: 2),
                          child: Text(
                            'Est. total: \$${_calculateTotalPrice(widget.product.cost).toStringAsFixed(2)}',
                            style: Theme.of(context).textTheme.labelSmall!
                                .apply(
                                  color: UColors.darkGrey,
                                  fontSizeFactor: 0.8,
                                ),
                          ),
                        ),
                    ],
                  ),
                ),
                SizedBox(width: 8),

                // Add to Cart Button
                Container(
                  decoration: BoxDecoration(
                    color: widget.product.isOutOfStock
                        ? UColors.grey
                        : UColors.dark,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(USizes.cardRadiusMd),
                      bottomRight: Radius.circular(USizes.productImageRadius),
                    ),
                  ),
                  child: SizedBox(
                    width: _calculateAddToCartButtonSize(screenWidth),
                    height: _calculateAddToCartButtonSize(screenWidth),
                    child: Icon(
                      Iconsax.add,
                      color: UColors.white,
                      size: _calculateAddToCartIconSize(screenWidth),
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

  bool _hasDiscount(ProductModel product) => product.cost > 50;

  String _getPriceCategory(double cost) {
    if (cost < 30) return 'Budget';
    if (cost < 100) return 'Standard';
    if (cost < 200) return 'Premium';
    return 'Luxury';
  }

  double _calculateTotalPrice(double cost) => cost + (cost * 0.1) + 5.0;

  double _calculateCardWidth(double screenWidth) {
    if (screenWidth < 350) return 160;
    if (screenWidth < 400) return 170;
    if (screenWidth < 600) return 180;
    if (screenWidth < 900) return 190;
    return 200;
  }

  double _calculateImageHeight(double screenHeight) {
    if (screenHeight < 600) return 120;
    if (screenHeight < 700) return 130;
    if (screenHeight < 800) return 140;
    return 150;
  }

  double _calculateIconSize(double screenWidth) {
    if (screenWidth < 350) return 13;
    if (screenWidth < 400) return 15;
    if (screenWidth < 600) return 18;
    return 26;
  }

  double _calculatePadding(double screenWidth) {
    if (screenWidth < 350) return 6;
    if (screenWidth < 400) return 8;
    if (screenWidth < 600) return 10;
    return 12;
  }

  double _calculateAddToCartButtonSize(double screenWidth) {
    if (screenWidth < 350) return 28;
    if (screenWidth < 400) return 30;
    if (screenWidth < 600) return 32;
    if (screenWidth < 900) return 34;
    return 36;
  }

  double _calculateAddToCartIconSize(double screenWidth) {
    if (screenWidth < 350) return 14;
    if (screenWidth < 400) return 16;
    if (screenWidth < 600) return 18;
    if (screenWidth < 900) return 20;
    return 22;
  }
}
