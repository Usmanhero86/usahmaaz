import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:iconsax/iconsax.dart';
import '../../../../providers/product_provider.dart';
import '../../layouts/grid_layout.dart';
import '../product_card/u_product_card_vertical.dart';

class USortableProducts extends StatefulWidget {
  const USortableProducts({super.key});

  @override
  State<USortableProducts> createState() => _USortableProductsState();
}

class _USortableProductsState extends State<USortableProducts> {
  String selectedSortOption = 'Name';

  @override
  Widget build(BuildContext context) {
    return Consumer<ProductProvider>(
      builder: (context, productController, child) {
        return Column(
          children: [
            ///-- Dropdown
            DropdownButtonFormField(
              decoration: const InputDecoration(prefixIcon: Icon(Iconsax.sort)),
              value: selectedSortOption,
              onChanged: (value) {
                setState(() {
                  selectedSortOption = value!;
                });
              },
              items:
                  [
                        'Name',
                        'Higher Price',
                        'Lower Price',
                        'Sale Price',
                        'Newest',
                        'Popular',
                      ]
                      .map(
                        (option) => DropdownMenuItem(
                          value: option,
                          child: Text(option),
                        ),
                      )
                      .toList(),
            ),
            const SizedBox(height: 32),

            ///--- Products Grid
            Builder(
              builder: (context) {
                final sortedProducts = productController.sortProducts(
                  selectedSortOption,
                );
                return UGridLayout(
                  itemCount: sortedProducts.length,
                  itemBuilder: (_, index) =>
                      UProductCardVertical(product: sortedProducts[index]),
                );
              },
            ),
          ],
        );
      },
    );
  }
}
