import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../../../common/widget/product/cart/add_remove_button.dart';
import '../../../../../../common/widget/product/cart/u_cart_item.dart';
import '../../../../../../common/widget/texts/u_product_price_text.dart';
import '../../../controller/cart_controller.dart'; // Add this import

class CartItemsWidget extends StatelessWidget {
  const CartItemsWidget({
    super.key,
    this.showAddRemoveButton = true
  });

  final bool showAddRemoveButton;

  @override
  Widget build(BuildContext context) {
    final cartController = Get.find<CartController>();

    return Obx(() => ListView.separated(
      shrinkWrap: true,
      separatorBuilder: (_, __) => SizedBox(height: 32),
      itemCount: cartController.cartItems.length,
      itemBuilder: (_, index) {
        final cartItem = cartController.cartItems[index];
        final product = cartItem.product;

        return Column(
          children: [
            UCartItem(product: product),
            if(showAddRemoveButton) SizedBox(height: 32),
            if(showAddRemoveButton) Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    SizedBox(width: 70),
                    // --Add & Remove Button
                    UProductQuantityWithAddRemoveWidget(productId: product.id),
                  ],
                ),
                UProductPriceText(price: cartController.getItemTotal(product.id).toStringAsFixed(2))
              ],
            )
          ],
        );
      },
    ));
  }
}