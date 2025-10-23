import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:usahmaaz/features/shop/screens/home/widget/u_home_categories.dart';
import 'package:usahmaaz/features/shop/screens/home/widget/u_promo_slider.dart';
import '../../../../../common/widget/custom_shapes/containers/primary_header_container.dart';
import '../../../../../common/widget/custom_shapes/containers/search_container.dart';
import '../../../../../common/widget/layouts/grid_layout.dart';
import '../../../../../common/widget/product/product_card/u_product_card_vertical.dart';
import '../../../../../common/widget/texts/section_heading.dart';
import '../../../../../utils/constants/image_strings.dart';
import '../../../../../utils/constants/sizes.dart';
import '../../../../services/api_service.dart';
import '../../../authentication/screens/products/product_upload_screen.dart';
import '../../controller/product_controller.dart';
import '../all_product/all_product.dart';
import 'widget/home_appbar.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final ProductController productController = Get.find<ProductController>();
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            UPrimaryHeaderContainer(
              child: Column(
                children: [
                  // -- Header
                  const UHomeAppBar(),
                  SizedBox(height: USizes.spaceBtnSections),

                  // -- SearchBar
                  const USearchContainer(text: 'Search in store'),
                  SizedBox(height: USizes.spaceBtnSections),

                  // -- Categories
                  Padding(
                    padding: const EdgeInsets.only(left: 24),
                    child: Column(
                      children: [
                        // --Heading
                        USectionHeading(
                          title: 'Popular Categories',
                          showActionButton: false,
                          textColor: Colors.white,
                        ),
                        SizedBox(height: USizes.spaceBtnItems),

                        // -- Categories
                        UHomeCategories(),
                      ],
                    ),
                  ),
                  SizedBox(height: USizes.spaceBtnSections),
                ],
              ),
            ),

            // Body content
            Padding(
              padding: EdgeInsets.all(USizes.defaultSpace),
              child: Column(
                children: [
                  UPromoSlider(
                    useApiImages: true,
                  ),
                  SizedBox(height: USizes.spaceBtnSections),

                  // -- Popular product
                  USectionHeading(
                    title: 'Popular Products',
                    onPressed: () => Get.to(() =>  AllProduct()),
                  ),
                  SizedBox(height: USizes.spaceBtnItems),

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
          ],
        ),
      ),
      floatingActionButton: // In your HomeScreen, add a debug button temporarily
      FloatingActionButton(
        onPressed: () {
          Get.to(() => ProductUploadScreen());
        },
        backgroundColor: Colors.blue,
        child: Icon(Icons.add),
      ),
    );
  }
}