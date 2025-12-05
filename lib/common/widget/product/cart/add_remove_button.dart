import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:iconsax/iconsax.dart';
import '../../../../providers/cart_provider.dart';
import '../../../../utils/constants/colors.dart';
import '../../../../utils/helpers/helper_functions.dart';
import '../../icons/u_circular_icon.dart';

class UProductQuantityWithAddRemoveWidget extends StatelessWidget {
  const UProductQuantityWithAddRemoveWidget({
    super.key,
    required this.cartItemIndex,
  });

  final int cartItemIndex;

  @override
  Widget build(BuildContext context) {
    final dark = UHelperFunctions.isDarkMode(context);

    return Consumer<CartProvider>(
      builder: (context, cartProvider, child) {
        // Check if the index is valid
        if (cartItemIndex < 0 ||
            cartItemIndex >= cartProvider.cartItems.length) {
          return Text(
            'Item not found',
            style: Theme.of(context).textTheme.bodySmall,
          );
        }

        final cartItem = cartProvider.cartItems[cartItemIndex];
        final quantity = cartItem.quantity;

        return Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            UCircularIcon(
              onPressed: () {
                if (quantity > 1) {
                  cartProvider.updateQuantity(cartItemIndex, quantity - 1);
                } else {
                  cartProvider.removeFromCart(cartItemIndex);
                }
              },
              icon: Iconsax.minus,
              width: 32,
              height: 32,
              size: 16,
              color: dark ? UColors.white : UColors.black,
              backgroundColor: dark ? UColors.darkGrey : Colors.grey[200],
            ),
            const SizedBox(width: 16),
            Text(
              quantity.toString(),
              style: Theme.of(context).textTheme.titleSmall,
            ),
            const SizedBox(width: 16),
            UCircularIcon(
              onPressed: () =>
                  cartProvider.updateQuantity(cartItemIndex, quantity + 1),
              icon: Iconsax.add,
              width: 32,
              height: 32,
              size: 16,
              color: UColors.white,
              backgroundColor: UColors.primaryColor,
            ),
          ],
        );
      },
    );
  }
}
