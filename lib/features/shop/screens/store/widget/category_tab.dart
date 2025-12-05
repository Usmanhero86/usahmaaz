import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:usahmaaz/common/widget/layouts/grid_layout.dart';
import 'package:usahmaaz/common/widget/product/product_card/u_product_card_vertical.dart';
import 'package:usahmaaz/utils/constants/sizes.dart';
import '../../../../../providers/product_provider.dart';

class CategoryTab extends StatelessWidget {
  const CategoryTab({super.key, required this.category});

  final String category;

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    return Padding(
      padding: EdgeInsets.all(
        screenWidth < 600 ? USizes.defaultSpace / 2 : USizes.defaultSpace,
      ),
      child: SingleChildScrollView(
        child: Column(
          children: [
            Consumer<ProductProvider>(
              builder: (context, productController, child) {
                final categoryProducts = productController
                    .getProductsByCategory(category);

                if (categoryProducts.isEmpty) {
                  return Center(
                    child: Padding(
                      padding: const EdgeInsets.all(20.0),
                      child: Column(
                        children: [
                          Text(
                            'No $category products found',
                            style: Theme.of(context).textTheme.bodyLarge,
                            textAlign: TextAlign.center,
                          ),
                          SizedBox(height: 10),
                          Text(
                            'Total products: ${productController.products.length}',
                            style: Theme.of(context).textTheme.bodySmall,
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    ),
                  );
                }

                return Column(
                  children: [
                    Text(
                      'Found ${categoryProducts.length} $category products',
                      style: Theme.of(context).textTheme.bodyMedium,
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(height: USizes.spaceBtnItems),
                    UGridLayout(
                      itemCount: categoryProducts.length,
                      itemBuilder: (_, index) => UProductCardVertical(
                        product: categoryProducts[index],
                      ),
                    ),
                  ],
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
