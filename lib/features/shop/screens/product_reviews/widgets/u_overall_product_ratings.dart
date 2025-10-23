import 'package:flutter/material.dart';
import 'package:usahmaaz/features/shop/screens/product_reviews/widgets/u_ratings_progress_indicator.dart';

class UOverallProductRatings extends StatelessWidget {
  const UOverallProductRatings({
    super.key,
    required this.productId,
  });

  final String productId;

  @override
  Widget build(BuildContext context) {
    // You can use productId here to fetch product-specific ratings data
    // For now, using static data as placeholder

    return Row(
      children: [
        Expanded(
          flex: 3,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '4.8',
                style: Theme.of(context).textTheme.displayLarge,
              ),
              Text(
                'Overall Rating',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              Text(
                'Product: ${productId.substring(0, 8)}...',
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ],
          ),
        ),
        Expanded(
          flex: 7,
          child: Column(
            children: [
              URatingsProgressIndicator(text: '5', value: 1.0, productId: productId),
              URatingsProgressIndicator(text: '4', value: 0.8, productId: productId),
              URatingsProgressIndicator(text: '3', value: 0.6, productId: productId),
              URatingsProgressIndicator(text: '2', value: 0.3, productId: productId),
              URatingsProgressIndicator(text: '1', value: 0.1, productId: productId),
            ],
          ),
        ),
      ],
    );
  }
}