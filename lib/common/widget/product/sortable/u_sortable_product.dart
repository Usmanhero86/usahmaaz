import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import '../../../../features/shop/controller/product_controller.dart';
import '../../layouts/grid_layout.dart';
import '../product_card/u_product_card_vertical.dart';

class USortableProducts extends StatelessWidget {
  const USortableProducts({super.key});

  @override
  Widget build(BuildContext context) {
    final ProductController productController = Get.find<ProductController>();

    return Column(
      children: [
        ///-- Dropdown
        DropdownButtonFormField(
          decoration: const InputDecoration(prefixIcon: Icon(Iconsax.sort)),
          onChanged: (value){},
          items: [
            'Name', 'Higher Price', 'Lower Price', 'Sale Price', 'Newest', 'Popular'
          ].map((option) => DropdownMenuItem(
            value: option,
            child: Text(option),
          )).toList(),
        ),
        const SizedBox(height: 32),

        ///--- Products Grid
        Obx(() => UGridLayout(
          itemCount: productController.products.length,
          itemBuilder: (_, index) => UProductCardVertical(
            product: productController.products[index],
          ),
        )),
      ],
    );
  }
}