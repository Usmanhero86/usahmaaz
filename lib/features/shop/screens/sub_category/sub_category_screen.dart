import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:usahmaaz/features/shop/models/product_model.dart';
import '../../../../../common/widget/appbar/u_app_bar.dart';
import '../../../../../common/widget/image/u_rounded_image.dart';
import '../../../../../common/widget/product/product_card/u_product_card_horizontal.dart';
import '../../../../../common/widget/texts/section_heading.dart';
import '../../../../../utils/constants/image_strings.dart';
import '../../../../utils/constants/sizes.dart';
import '../../../../providers/product_provider.dart';

class SubCategoryScreen extends StatelessWidget {
  const SubCategoryScreen({super.key, required this.category});

  final String category;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: UAppBar(
        showBackArrow: true,
        title: Text(category, style: Theme.of(context).textTheme.headlineSmall),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              // Dynamic Banner from API for this category
              Consumer<ProductProvider>(
                builder: (context, productController, child) {
                  if (productController.isLoading) {
                    return Container(
                      width: double.infinity,
                      height: 150,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(
                          USizes.productImageRadius,
                        ),
                        color: Colors.grey[300],
                      ),
                      child: const Center(child: CircularProgressIndicator()),
                    );
                  }

                  final categoryProducts = productController
                      .getProductsByCategory(category);

                  if (categoryProducts.isEmpty) {
                    return URoundedImage(
                      width: double.infinity,
                      imageUrl: UImages.shirt1,
                      applyImageRadius: true,
                    );
                  }

                  // Get first product with image for banner
                  final bannerProduct = categoryProducts.firstWhere(
                    (product) => product.images.isNotEmpty,
                    orElse: () => categoryProducts.first,
                  );

                  return URoundedImage(
                    width: double.infinity,
                    imageUrl: bannerProduct.firstImage,
                    applyImageRadius: true,
                  );
                },
              ),
              const SizedBox(height: 32),

              // --- Products from API for this category
              Consumer<ProductProvider>(
                builder: (context, productController, child) {
                  if (productController.isLoading) {
                    return const Center(child: CircularProgressIndicator());
                  }

                  final categoryProducts = productController
                      .getProductsByCategory(category);

                  if (categoryProducts.isEmpty) {
                    return Column(
                      children: [
                        USectionHeading(
                          title: 'All Products',
                          onPressed: () {},
                        ),
                        const SizedBox(height: 8),
                        _buildAllProductsHorizontalList(
                          productController.products,
                        ),
                      ],
                    );
                  }

                  return Column(
                    children: [
                      USectionHeading(
                        title: '$category Products',
                        onPressed: () {},
                        showActionButton: categoryProducts.length > 4,
                      ),
                      const SizedBox(height: 8),
                      _buildProductsHorizontalList(categoryProducts),
                    ],
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildProductsHorizontalList(List<ProductModel> products) {
    return SizedBox(
      height: 120,
      child: ListView.separated(
        itemCount: products.length > 4 ? 4 : products.length,
        scrollDirection: Axis.horizontal,
        shrinkWrap: true,
        separatorBuilder: (BuildContext context, int index) =>
            const SizedBox(width: 16),
        itemBuilder: (context, index) {
          final product = products[index];
          return UProductCardHorizontal(product: product);
        },
      ),
    );
  }

  Widget _buildAllProductsHorizontalList(List<ProductModel> products) {
    return SizedBox(
      height: 120,
      child: ListView.separated(
        itemCount: products.length > 4 ? 4 : products.length,
        scrollDirection: Axis.horizontal,
        shrinkWrap: true,
        separatorBuilder: (BuildContext context, int index) =>
            const SizedBox(width: 16),
        itemBuilder: (context, index) {
          final product = products[index];
          return UProductCardHorizontal(product: product);
        },
      ),
    );
  }
}
