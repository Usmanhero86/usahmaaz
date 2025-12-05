import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:iconsax/iconsax.dart';
import '../../../../../../common/widget/icons/u_circular_icon.dart';
import '../../../../../../common/widget/texts/u_product_price_text.dart';
import '../../../../../../utils/constants/colors.dart';
import '../../../../../../utils/constants/sizes.dart';
import '../../../../../../utils/helpers/helper_functions.dart';
import '../../../../../providers/cart_provider.dart';
import '../../../../../providers/product_attribute_provider.dart';
import '../../../models/product_model.dart';

class UBottomAddToCart extends StatelessWidget {
  const UBottomAddToCart({super.key, required this.product});

  final ProductModel product;

  @override
  Widget build(BuildContext context) {
    final dark = UHelperFunctions.isDarkMode(context);
    final screenWidth = MediaQuery.of(context).size.width;
    final isSmallScreen = screenWidth < 600;

    return Consumer2<ProductAttributeProvider, CartProvider>(
      builder: (context, attributeController, cartController, child) {
        final totalPrice =
            attributeController.getCurrentPrice(product.cost) *
            attributeController.quantity;

        return Container(
          padding: EdgeInsets.symmetric(
            horizontal: isSmallScreen
                ? USizes.defaultSpace / 2
                : USizes.defaultSpace,
            vertical: isSmallScreen
                ? USizes.defaultSpace / 3
                : USizes.defaultSpace / 2,
          ),
          decoration: BoxDecoration(
            color: dark ? UColors.darkerGrey : UColors.light,
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(USizes.cardRadiusLg),
              topRight: Radius.circular(USizes.cardRadiusLg),
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              // Quantity Selector
              Row(
                children: [
                  UCircularIcon(
                    icon: Iconsax.minus,
                    onPressed: attributeController.decreaseQuantity,
                    width: isSmallScreen ? 32 : 40,
                    height: isSmallScreen ? 32 : 40,
                    color: Colors.white,
                    backgroundColor: UColors.dark,
                  ),
                  SizedBox(
                    width: isSmallScreen
                        ? USizes.spaceBtnItems / 2
                        : USizes.spaceBtnItems,
                  ),
                  Text(
                    attributeController.quantity.toString(),
                    style: Theme.of(context).textTheme.titleSmall,
                  ),
                  SizedBox(
                    width: isSmallScreen
                        ? USizes.spaceBtnItems / 2
                        : USizes.spaceBtnItems,
                  ),
                  UCircularIcon(
                    icon: Iconsax.add,
                    onPressed: attributeController.increaseQuantity,
                    width: isSmallScreen ? 32 : 40,
                    height: isSmallScreen ? 32 : 40,
                    color: Colors.white,
                    backgroundColor: UColors.primaryColor,
                  ),
                ],
              ),

              // Add to Cart Button with Total Price
              ElevatedButton(
                onPressed: product.isInStock
                    ? () => _addToCart(
                        context,
                        product,
                        attributeController,
                        cartController,
                      )
                    : null,
                style: ElevatedButton.styleFrom(
                  padding: EdgeInsets.symmetric(
                    horizontal: isSmallScreen ? USizes.sm : USizes.defaultSpace,
                    vertical: isSmallScreen ? USizes.xs : USizes.sm,
                  ),
                  backgroundColor: UColors.black,
                  side: const BorderSide(color: UColors.black),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      "Add To Cart",
                      style: Theme.of(context).textTheme.bodyMedium?.apply(
                        color: UColors.white,
                        fontSizeFactor: isSmallScreen ? 0.9 : 1.0,
                      ),
                    ),
                    UProductPriceText(
                      price: totalPrice.toStringAsFixed(2),
                      isLarge: false,
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  void _addToCart(
    BuildContext context,
    ProductModel product,
    ProductAttributeProvider attributeController,
    CartProvider cartController,
  ) {
    final selectedColor = attributeController
        .availableColors[attributeController.selectedColorIndex];
    final selectedSize = attributeController
        .availableSizes[attributeController.selectedSizeIndex];
    final quantity = attributeController.quantity;
    final unitPrice = attributeController.getCurrentPrice(product.cost);
    final totalPrice = unitPrice * quantity;

    // Add to cart using CartProvider
    cartController.addToCart(
      product: product,
      selectedColor: selectedColor,
      selectedSize: selectedSize,
      quantity: quantity,
      unitPrice: unitPrice,
    );

    // Show success message
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('✅ ${product.productName} added to cart'),
            Text('Color: $selectedColor, Size: $selectedSize'),
            Text(
              'Quantity: $quantity, Total: \${totalPrice.toStringAsFixed(2)}',
            ),
            Text('Cart total: ${cartController.totalItems} items'),
          ],
        ),
        duration: const Duration(seconds: 3),
      ),
    );

    // Reset quantity after adding to cart
    attributeController.resetQuantity();
  }
}
