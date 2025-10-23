import 'package:flutter/material.dart';
import '../../../../features/shop/models/product_model.dart';
import '../../../../utils/constants/colors.dart';
import '../../../../utils/constants/image_strings.dart';
import '../../../../utils/helpers/helper_functions.dart';
import '../../image/u_rounded_image.dart';
import '../../texts/u_brand_title_text_with_verified_icon.dart';
import '../../texts/u_product_title_text.dart';

class UCartItem extends StatelessWidget {
  const UCartItem({super.key, required this.product,});

  final ProductModel product;

  @override
  Widget build(BuildContext context) {
    final dark = UHelperFunctions.isDarkMode(context);
    return Row(
      children: [
        // -- Image
        URoundedImage(imageUrl: UImages.s4,
          width: 60,
          height: 60,
          padding: EdgeInsetsDirectional.all(8),
          backgroundColor: dark ? UColors.darkerGrey : Colors.grey[100],
        ),
        SizedBox(width: 16),

        // -- Title, Price & Size
        Expanded(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              UBrandTitleWithVerifiedIcon(title: 'Nike'),
              Flexible(child: UProductTitleText(title: 'Grey Sport Shoe', maxLines: 1)),

              // -- Attributes
              Text.rich(
                  TextSpan(
                      children: [
                        TextSpan(text: 'Color ',style: Theme.of(context).textTheme.bodySmall),
                        TextSpan(text: 'Green ',style: Theme.of(context).textTheme.bodyLarge),
                        TextSpan(text: 'Size ',style: Theme.of(context).textTheme.bodySmall),
                        TextSpan(text: 'Ss 43',style: Theme.of(context).textTheme.bodyLarge),
                      ]
                  ))
            ],
          ),
        )

      ],
    );
  }
}