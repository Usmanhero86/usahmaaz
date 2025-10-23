import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import '../../../features/shop/controller/cart_controller.dart';
import '../../../features/shop/screens/cart/cart_screen.dart';
import '../../../utils/constants/colors.dart';

class UCartCounterIcon extends StatelessWidget {
  const UCartCounterIcon({
    super.key,
    required this.onPressed,
     this.iconColor = Colors.black
  });
  final VoidCallback onPressed;
  final Color iconColor;

  @override
  Widget build(BuildContext context) {
    final cartController = Get.find<CartController>();
    return Stack(
        children: [
          IconButton(onPressed: ()=> Get.to(()=> CartScreen()), icon: Icon(
              Iconsax.shopping_bag, color: iconColor)),
          Positioned(
            right: 0,
            child: Container(
              width: 18,
              height: 18,
              decoration: BoxDecoration(
                  color: UColors.black,
                  borderRadius: BorderRadius.circular(100)
              ),
              child: Center(
                child: Text(
                  cartController.totalItems.toString(),
                  style: Theme.of(context).textTheme.labelLarge!.apply(
                      color: UColors.white, fontSizeFactor: 0.8
                  ),),
              ),
            ),
          ),

        ] );
  }
}