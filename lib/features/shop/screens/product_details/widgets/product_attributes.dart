import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../../../common/widget/chips/u_choice_chip.dart';
import '../../../../../../common/widget/custom_shapes/containers/u_rounded_container.dart';
import '../../../../../../common/widget/texts/section_heading.dart';
import '../../../../../../common/widget/texts/u_product_price_text.dart';
import '../../../../../../common/widget/texts/u_product_title_text.dart';
import '../../../../../../utils/constants/colors.dart';
import '../../../../../../utils/constants/sizes.dart';
import '../../../../../../utils/helpers/helper_functions.dart';
import '../../../../../providers/product_attribute_provider.dart';
import '../../../models/product_model.dart';

class ProductAttributes extends StatelessWidget {
  const ProductAttributes({super.key, required this.product});

  final ProductModel product;

  @override
  Widget build(BuildContext context) {
    final isDark = UHelperFunctions.isDarkMode(context);

    return Consumer<ProductAttributeProvider>(
      builder: (context, controller, child) {
        return Column(
          children: [
            // -- Selected Attribute, Pricing & Description
            URoundedContainer(
              padding: EdgeInsets.all(USizes.md),
              backgroundColor: isDark ? UColors.darkerGrey : UColors.grey,
              child: Column(
                children: [
                  // Title, Price and Stock Status
                  Row(
                    children: [
                      const USectionHeading(
                        title: 'Variation:',
                        showActionButton: false,
                      ),
                      SizedBox(width: USizes.spaceBtnItems),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Price
                          Row(
                            children: [
                              const UProductTitleText(
                                title: 'Price:',
                                smallSize: true,
                              ),
                              SizedBox(width: USizes.spaceBtnItems),
                              // Original Price (if on sale)
                              if (controller.isOnSale)
                                Text(
                                  product.cost.toStringAsFixed(2),
                                  style: Theme.of(context).textTheme.titleSmall!
                                      .apply(
                                        decoration: TextDecoration.lineThrough,
                                      ),
                                ),
                              SizedBox(width: USizes.spaceBtnItems),
                              // Sale Price
                              UProductPriceText(
                                price: controller
                                    .getCurrentPrice(product.cost)
                                    .toStringAsFixed(2),
                              ),
                            ],
                          ),
                          // Stock
                          Row(
                            children: [
                              const UProductTitleText(
                                title: 'Stock:',
                                smallSize: true,
                              ),
                              SizedBox(width: USizes.spaceBtnItems),
                              Text(
                                product.isInStock ? 'In Stock' : 'Out of Stock',
                                style: Theme.of(context).textTheme.titleMedium!
                                    .apply(
                                      color: product.isInStock
                                          ? Colors.green
                                          : Colors.red,
                                    ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                  SizedBox(height: USizes.spaceBtnItems),

                  //-- Variation Description
                  UProductTitleText(
                    title: controller.getSelectedVariationDescription(),
                    smallSize: true,
                    maxLines: 4,
                  ),
                ],
              ),
            ),
            SizedBox(height: USizes.spaceBtnSections),

            /// -- Colors
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const USectionHeading(title: 'Colors', showActionButton: false),
                SizedBox(height: USizes.spaceBtnItems / 2),
                Wrap(
                  spacing: 8,
                  children: [
                    for (int i = 0; i < controller.availableColors.length; i++)
                      UChoiceChip(
                        text: controller.availableColors[i],
                        selected: controller.selectedColorIndex == i,
                        onSelected: (value) => controller.setColorIndex(i),
                      ),
                  ],
                ),
              ],
            ),

            SizedBox(height: USizes.spaceBtnSections),

            /// -- Sizes
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const USectionHeading(title: 'Sizes', showActionButton: false),
                SizedBox(height: USizes.spaceBtnItems / 2),
                Wrap(
                  spacing: 8,
                  children: [
                    for (int i = 0; i < controller.availableSizes.length; i++)
                      UChoiceChip(
                        text: controller.availableSizes[i],
                        selected: controller.selectedSizeIndex == i,
                        onSelected: (value) => controller.setSizeIndex(i),
                      ),
                  ],
                ),
              ],
            ),
          ],
        );
      },
    );
  }
}
