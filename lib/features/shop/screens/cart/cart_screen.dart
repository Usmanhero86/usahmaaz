import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:usahmaaz/features/shop/screens/cart/widget/cart_items_widget.dart';
import '../../../../../common/widget/appbar/u_app_bar.dart';
import '../../controller/cart_controller.dart';
import '../checkout/checkout_screen.dart';


class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cartController = Get.find<CartController>();
    return Scaffold(
      appBar: UAppBar(
        showBackArrow: true,
        title: Text('Cart', style: Theme.of(context).textTheme.headlineSmall),
      ),
      body: Padding(padding: EdgeInsets.all(24),
      child: CartItemsWidget(),
      ),

      /// -- Checkout Button

      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(24),
        child: ElevatedButton(onPressed: ()=> Get.to(()=> CheckoutScreen()),
          child: Text(cartController.totalPrice.toStringAsFixed(2)),
        ))

    );
  }
}






