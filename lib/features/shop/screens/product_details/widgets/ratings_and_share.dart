import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

class RatingsAndShare extends StatelessWidget {
  const RatingsAndShare({
    super.key,
    required this.productId,
  });

  final String productId;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        // --Ratings
        Row(
          children: [
            const Icon(Iconsax.star5, color: Colors.amber, size: 24),
            const SizedBox(width: 8),
            Text.rich(
              TextSpan(
                children: [
                  TextSpan(
                    text: '4.8', // You can make this dynamic from product data
                    style: Theme.of(context).textTheme.bodyLarge,
                  ),
                  TextSpan(
                    text: ' (128)', // You can make this dynamic
                  ),
                ],
              ),
            ),
          ],
        ),

        // --Share Button
        IconButton(
          onPressed: () {
            _shareProduct(context, productId);
          },
          icon: const Icon(Iconsax.share, size: 24),
        ),
      ],
    );
  }

  void _shareProduct(BuildContext context, String productId) {
    // Implement share functionality
    final shareText = 'Check out this amazing product! Product ID: $productId';

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Sharing product: $productId'),
        duration: const Duration(seconds: 2),
      ),
    );

    print('📤 Sharing product: $productId');
    print('Share text: $shareText');
  }
}