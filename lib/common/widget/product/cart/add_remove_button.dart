import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import '../../../../features/shop/controller/cart_controller.dart';
import '../../../../utils/constants/colors.dart';
import '../../../../utils/helpers/helper_functions.dart';
import '../../icons/u_circular_icon.dart';

class UProductQuantityWithAddRemoveWidget extends StatelessWidget {
  const UProductQuantityWithAddRemoveWidget({
    super.key,
    required this.productId,
  });

  final String productId;

  @override
  Widget build(BuildContext context) {
    final dark = UHelperFunctions.isDarkMode(context);
    final cartController = Get.find<CartController>();

    return Obx(() {
      final quantity = cartController.getQuantity(productId);

      return Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          UCircularIcon(
            onPressed: () => cartController.decreaseQuantity(productId),
            icon: Iconsax.minus,
            width: 32,
            height: 32,
            size: 16,
            color: dark ? UColors.white : UColors.black,
            backgroundColor: dark ? UColors.darkGrey : Colors.grey[200],
          ),
          SizedBox(width: 16),
          Text(quantity.toString(), style: Theme.of(context).textTheme.titleSmall),
          SizedBox(width: 16),
          UCircularIcon(
            onPressed: () => cartController.increaseQuantity(productId),
            icon: Iconsax.add,
            width: 32,
            height: 32,
            size: 16,
            color: UColors.white,
            backgroundColor: UColors.primaryColor,
          ),
        ],
      );
    });
  }
}