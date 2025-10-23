import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:usahmaaz/common/widget/layouts/grid_layout.dart';
import 'package:usahmaaz/common/widget/product/product_card/u_product_card_vertical.dart';
import 'package:usahmaaz/utils/constants/sizes.dart';
import '../../../controller/product_controller.dart';

class CategoryTab extends StatelessWidget {
  const CategoryTab({super.key});

  @override
  Widget build(BuildContext context) {
    final ProductController productController = Get.find<ProductController>();

    return Padding(
      padding:  EdgeInsets.all(USizes.defaultSpace),
      child: SingleChildScrollView(
        child: Column(
          children: [
            // Use products from controller
            Obx(() => UGridLayout(
              itemCount: productController.products.length,
              itemBuilder: (_, index) => UProductCardVertical(
                product: productController.products[index],
              ),
            )),
          ],
        ),
      ),
    );
  }
}