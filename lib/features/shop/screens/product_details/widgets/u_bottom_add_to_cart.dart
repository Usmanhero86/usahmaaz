import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:usahmaaz/features/shop/screens/product_details/widgets/product_attributes.dart';
import '../../../../../../common/widget/icons/u_circular_icon.dart';
import '../../../../../../common/widget/texts/u_product_price_text.dart';
import '../../../../../../utils/constants/colors.dart';
import '../../../../../../utils/constants/sizes.dart';
import '../../../../../../utils/helpers/helper_functions.dart';
import '../../../controller/product_attribute_controller.dart';
import '../../../models/product_model.dart';

class UBottomAddToCart extends StatelessWidget {
  const UBottomAddToCart({
    super.key,
    required this.product,
  });

  final ProductModel product;

  @override
  Widget build(BuildContext context) {
    final dark = UHelperFunctions.isDarkMode(context);
    final controller = Get.find<ProductAttributeController>();

    return Container(
      padding:  EdgeInsets.symmetric(
        horizontal: USizes.defaultSpace,
        vertical: USizes.defaultSpace / 2,
      ),
      decoration: BoxDecoration(
        color: dark ? UColors.darkerGrey : UColors.light,
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(USizes.cardRadiusLg),
          topRight: Radius.circular(USizes.cardRadiusLg),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Quantity Selector
          Row(
            children: [
              UCircularIcon(
                icon: Iconsax.minus,
                onPressed: controller.decreaseQuantity,
                width: 40,
                height: 40,
                color: Colors.white,
                backgroundColor: UColors.dark,
              ),
               SizedBox(width: USizes.spaceBtnItems),
              Obx(() => Text(
                controller.quantity.value.toString(),
                style: Theme.of(context).textTheme.titleSmall,
              )),
               SizedBox(width: USizes.spaceBtnItems),
              UCircularIcon(
                icon: Iconsax.add,
                onPressed: controller.increaseQuantity,
                width: 40,
                height: 40,
                color: Colors.white,
                backgroundColor: UColors.primaryColor,
              ),
            ],
          ),

          // Add to Cart Button with Total Price
          Obx(() {
            final totalPrice = controller.getCurrentPrice(product.cost) * controller.quantity.value;

            return ElevatedButton(
              onPressed: product.isInStock ? () {
                _addToCart(context, product, controller);
              } : null,
              style: ElevatedButton.styleFrom(
                padding: EdgeInsets.symmetric(
                  horizontal: USizes.defaultSpace,
                  vertical: USizes.sm,
                ),
                backgroundColor: UColors.black,
                side: const BorderSide(color: UColors.black),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    "Add To Cart",
                    style: Theme.of(context).textTheme.bodyMedium?.apply(color: UColors.white),
                  ),
                  UProductPriceText(
                    price: totalPrice.toStringAsFixed(2),
                    isLarge: false,
                  ),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }

  void _addToCart(BuildContext context, ProductModel product, ProductAttributeController controller) {
    final selectedColor = controller.availableColors[controller.selectedColorIndex.value];
    final selectedSize = controller.availableSizes[controller.selectedSizeIndex.value];
    final quantity = controller.quantity.value;
    final totalPrice = controller.getCurrentPrice(product.cost) * quantity;

    // Show success message
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('✅ ${product.productName} added to cart'),
            Text('Color: $selectedColor, Size: $selectedSize'),
            Text('Quantity: $quantity, Total: \$${totalPrice.toStringAsFixed(2)}'),
          ],
        ),
        duration: const Duration(seconds: 3),
      ),
    );

    // Here you would typically call your cart service
    print('🛒 Added to cart:');
    print('   Product: ${product.productName}');
    print('   ID: ${product.id}');
    print('   Color: $selectedColor');
    print('   Size: $selectedSize');
    print('   Quantity: $quantity');
    print('   Unit Price: \$${controller.getCurrentPrice(product.cost).toStringAsFixed(2)}');
    print('   Total: \$${totalPrice.toStringAsFixed(2)}');
  }
}