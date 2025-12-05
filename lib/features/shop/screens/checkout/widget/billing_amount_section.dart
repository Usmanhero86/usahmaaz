import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../../../providers/cart_provider.dart';

class BillingAmountSection extends StatelessWidget {
  const BillingAmountSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<CartProvider>(
      builder: (context, cartController, child) {
        return Column(
          children: [
            // -- Subtotal
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Sub Total',
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                Text(
                  '\$${cartController.subtotal.toStringAsFixed(2)}',
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ],
            ),
            SizedBox(height: 8),

            // -- Shipping Fee (7% of subtotal)
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Shipping Fee (7%)',
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                Text(
                  '\$${cartController.shippingFee.toStringAsFixed(2)}',
                  style: Theme.of(context).textTheme.labelLarge,
                ),
              ],
            ),
            SizedBox(height: 8),

            // -- Tax Fee
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Tax Fee', style: Theme.of(context).textTheme.bodyMedium),
                Text(
                  '\$${cartController.taxFee.toStringAsFixed(2)}',
                  style: Theme.of(context).textTheme.labelLarge,
                ),
              ],
            ),
            SizedBox(height: 8),

            // -- Divider
            Divider(),
            SizedBox(height: 8),

            // -- Order total
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Order Total',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                Text(
                  '\$${cartController.orderTotal.toStringAsFixed(2)}',
                  style: Theme.of(context).textTheme.headlineSmall?.apply(
                    color: Colors.green,
                    fontWeightDelta: 2,
                  ),
                ),
              ],
            ),
          ],
        );
      },
    );
  }
}
