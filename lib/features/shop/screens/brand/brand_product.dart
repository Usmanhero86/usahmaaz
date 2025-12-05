import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:usahmaaz/features/shop/models/brand_model.dart';
import '../../../../../common/widget/appbar/u_app_bar.dart';
import '../../../../../common/widget/brands/u_brand_card.dart';
import '../../../../../common/widget/product/sortable/u_sortable_product.dart';
import '../../../../providers/product_provider.dart';

class BrandProduct extends StatelessWidget {
  final BrandModel brand;

  const BrandProduct({super.key, required this.brand});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      appBar: UAppBar(
        showBackArrow: true,
        title: Text(
          brand.name,
          style: Theme.of(context).textTheme.headlineMedium,
        ),
      ),
      body: SingleChildScrollView(
        scrollDirection: Axis.vertical,
        physics: const AlwaysScrollableScrollPhysics(),
        child: Padding(
          padding: EdgeInsets.all(screenWidth < 600 ? 16 : 24),
          child: Column(
            children: [
              ///-- Brand Detail
              UBrandCard(
                showBorder: true,
                title: brand.name,
                productsNo: '${brand.productsCount} Products',
                image: brand.image,
              ),
              SizedBox(height: screenWidth < 600 ? 24 : 32),

              ///-- Products for this brand
              Consumer<ProductProvider>(
                builder: (context, controller, child) {
                  final brandProducts = controller.getProductsByBrand(
                    brand.name,
                  );

                  if (controller.isLoading) {
                    return const Center(child: CircularProgressIndicator());
                  }

                  if (brandProducts.isEmpty) {
                    return Center(
                      child: Text(
                        'No products found for ${brand.name}',
                        style: Theme.of(context).textTheme.bodyMedium,
                        textAlign: TextAlign.center,
                      ),
                    );
                  }

                  return USortableProducts();
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
