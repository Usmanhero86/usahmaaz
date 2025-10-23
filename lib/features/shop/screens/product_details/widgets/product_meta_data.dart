import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:usahmaaz/features/shop/screens/product_details/widgets/product_attributes.dart';
import '../../../../../../common/widget/custom_shapes/containers/u_rounded_container.dart';
import '../../../../../../common/widget/image/u_circular_image.dart';
import '../../../../../../common/widget/texts/u_brand_title_text_with_verified_icon.dart';
import '../../../../../../common/widget/texts/u_product_price_text.dart';
import '../../../../../../common/widget/texts/u_product_title_text.dart';
import '../../../../../../utils/constants/colors.dart';
import '../../../../../../utils/constants/enums.dart';
import '../../../../../../utils/constants/image_strings.dart';
import '../../../../../../utils/constants/sizes.dart';
import '../../../controller/product_attribute_controller.dart';
import '../../../models/product_model.dart';

class ProductMetaData extends StatelessWidget {
  const ProductMetaData({
    super.key,
    required this.product,
  });

  final ProductModel product;

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<ProductAttributeController>();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // --Price and Sale Price
        Obx(() {
          final currentPrice = controller.getCurrentPrice(product.cost);
          final isOnSale = controller.isOnSale;

          return Row(
            children: [
              // -- Sale Tag
              if (isOnSale)
                URoundedContainer(
                  radius: USizes.sm,
                  backgroundColor: UColors.secondary.withOpacity(0.8),
                  padding: const EdgeInsets.symmetric(
                    horizontal: USizes.sm,
                    vertical: USizes.xs,
                  ),
                  child: Text(
                    '${((product.cost - currentPrice) / product.cost * 100).round()}%',
                    style: Theme.of(context).textTheme.labelLarge!.apply(
                      color: UColors.black,
                    ),
                  ),
                ),
              if (isOnSale)  SizedBox(width: USizes.spaceBtnItems),

              // -- Original Price (if on sale)
              if (isOnSale)
                Text(
                  '\$${product.cost.toStringAsFixed(2)}',
                  style: Theme.of(context).textTheme.titleSmall!.apply(
                    decoration: TextDecoration.lineThrough,
                  ),
                ),
              if (isOnSale)  SizedBox(width: USizes.spaceBtnItems),

              // -- Current Price
              UProductPriceText(price: currentPrice.toStringAsFixed(2)),
            ],
          );
        }),

         SizedBox(height: USizes.spaceBtnItems),

        // -- Title
        UProductTitleText(title: product.productName),
         SizedBox(height: USizes.spaceBtnItems / 2),

        // -- Stock Status
        Row(
          children: [
            const UProductTitleText(title: 'Status:'),
             SizedBox(width: USizes.spaceBtnItems),
            Text(
              product.isInStock ? 'In Stock' : 'Out of Stock',
              style: Theme.of(context).textTheme.titleMedium!.apply(
                color: product.isInStock ? Colors.green : Colors.red,
              ),
            ),
          ],
        ),
         SizedBox(height: USizes.spaceBtnItems / 2),

        // -- Brand
        Row(
          children: [
            UCircularImage(
              image: UImages.s4,
              width: 32,
              height: 32,
              overlayColor: Colors.white,
            ),
             SizedBox(width: USizes.spaceBtnItems / 2),
            const UBrandTitleWithVerifiedIcon(
              title: 'Nike', // You can make this dynamic
              brandTextSize: TextSizes.medium,
            ),
          ],
        ),
      ],
    );
  }
}