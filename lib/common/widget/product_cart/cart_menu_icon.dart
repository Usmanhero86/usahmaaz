import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:iconsax/iconsax.dart';
import '../../../providers/cart_provider.dart';
import '../../../features/shop/screens/cart/cart_screen.dart';
import '../../../utils/constants/colors.dart';

class UCartCounterIcon extends StatelessWidget {
  const UCartCounterIcon({
    super.key,
    this.onPressed,
    this.iconColor = Colors.black,
  });

  final VoidCallback? onPressed;
  final Color iconColor;

  @override
  Widget build(BuildContext context) {
    return Consumer<CartProvider>(
      builder: (context, cartProvider, child) {
        return Stack(
          children: [
            IconButton(
              onPressed: () {
                // Navigate to cart only if there are items
                if (cartProvider.cartItems.isNotEmpty) {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const CartScreen()),
                  );
                } else {
                  // Show a message if cart is empty
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Your cart is empty'),
                      duration: Duration(seconds: 2),
                    ),
                  );
                }
                // Call the custom onPressed if provided
                onPressed?.call();
              },
              icon: Icon(Iconsax.shopping_bag, color: iconColor),
            ),
            Positioned(
              right: 0,
              child: Container(
                width: 18,
                height: 18,
                decoration: BoxDecoration(
                  color: UColors.black,
                  borderRadius: BorderRadius.circular(100),
                ),
                child: Center(
                  child: Text(
                    cartProvider.totalItems.toString(),
                    style: Theme.of(context).textTheme.labelLarge!.apply(
                      color: UColors.white,
                      fontSizeFactor: 0.8,
                    ),
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
