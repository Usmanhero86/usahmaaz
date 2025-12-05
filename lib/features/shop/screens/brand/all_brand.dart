import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../../common/widget/appbar/u_app_bar.dart';
import '../../../../../common/widget/brands/u_brand_card.dart';
import '../../../../../common/widget/layouts/grid_layout.dart';
import '../../../../../common/widget/texts/section_heading.dart';
import '../../../../providers/product_provider.dart';
import 'brand_product.dart';

class AllBrand extends StatelessWidget {
  const AllBrand({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      appBar: UAppBar(
        showBackArrow: true,
        title: Text(
          'Brands',
          style: Theme.of(context).textTheme.headlineMedium,
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(screenWidth < 600 ? 16 : 24),
          child: Column(
            children: [
              ///--- Heading
              const USectionHeading(title: 'Brands'),
              const SizedBox(height: 16),

              ///--- Debug Info
              Consumer<ProductProvider>(
                builder: (context, controller, child) {
                  return Column(
                    children: [
                      Text(
                        'Total brands: ${controller.brands.length}',
                        style: Theme.of(context).textTheme.bodySmall,
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Loading: ${controller.isLoading}',
                        style: Theme.of(context).textTheme.bodySmall,
                        textAlign: TextAlign.center,
                      ),
                    ],
                  );
                },
              ),
              const SizedBox(height: 16),

              ///--- Dynamic Brands
              Consumer<ProductProvider>(
                builder: (context, controller, child) {
                  if (controller.isLoading) {
                    return const Center(child: CircularProgressIndicator());
                  }

                  if (controller.brands.isEmpty) {
                    return const Center(
                      child: Column(
                        children: [
                          Icon(
                            Icons.business_center,
                            size: 64,
                            color: Colors.grey,
                          ),
                          SizedBox(height: 16),
                          Text('No brands found', textAlign: TextAlign.center),
                        ],
                      ),
                    );
                  }

                  return UGridLayout(
                    mainAxisExtent: 80,
                    itemCount: controller.brands.length,
                    itemBuilder: (_, index) {
                      final brand = controller.brands[index];
                      return UBrandCard(
                        showBorder: true,
                        onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => BrandProduct(brand: brand),
                          ),
                        ),
                        title: brand.name,
                        productsNo: '${brand.productsCount} Products',
                        image: brand.image,
                      );
                    },
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
