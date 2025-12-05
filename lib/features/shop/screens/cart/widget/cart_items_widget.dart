import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:usahmaaz/providers/cart_provider.dart';

class CartItemsWidget extends StatelessWidget {
  const CartItemsWidget({super.key, this.showAddRemoveButton = true});

  final bool showAddRemoveButton;

  @override
  Widget build(BuildContext context) {
    return Consumer<CartProvider>(
      builder: (context, cartProvider, child) {
        return ListView.separated(
          shrinkWrap: true,
          separatorBuilder: (_, __) => const SizedBox(height: 32),
          itemCount: cartProvider.cartItems.length,
          itemBuilder: (_, index) {
            final cartItem = cartProvider.cartItems[index];
            final product = cartItem.product;

            return Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withValues(alpha: 0.1),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Product image
                  Container(
                    width: 80,
                    height: 80,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      image: DecorationImage(
                        image: NetworkImage(product.firstImage),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),

                  // Product details
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          product.productName,
                          style: Theme.of(context).textTheme.titleSmall,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Color: ${cartItem.selectedColor}',
                          style: Theme.of(
                            context,
                          ).textTheme.bodySmall?.apply(color: Colors.grey),
                        ),
                        Text(
                          'Size: ${cartItem.selectedSize}',
                          style: Theme.of(
                            context,
                          ).textTheme.bodySmall?.apply(color: Colors.grey),
                        ),
                        const SizedBox(height: 8),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Quantity: ${cartItem.quantity}',
                              style: Theme.of(context).textTheme.bodyMedium,
                            ),
                            Text(
                              '\$${cartItem.totalPrice.toStringAsFixed(2)}',
                              style: Theme.of(context).textTheme.titleSmall
                                  ?.apply(
                                    color: Colors.black,
                                    fontWeightDelta: 2,
                                  ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }
}
