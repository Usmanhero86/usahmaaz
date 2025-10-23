import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import '../../../../utils/constants/colors.dart';
import '../../../../utils/constants/image_strings.dart';
import '../../../../utils/constants/sizes.dart';
import '../../../../utils/helpers/helper_functions.dart';
import '../../../styles/u_shadow_style.dart';
import '../../custom_shapes/containers/u_rounded_container.dart';
import '../../icons/u_circular_icon.dart';
import '../../image/u_rounded_image.dart';
import '../../texts/u_brand_title_text_with_verified_icon.dart';
import '../../texts/u_product_price_text.dart';
import '../../texts/u_product_title_text.dart';

class UProductCardHorizontal extends StatelessWidget {
  const UProductCardHorizontal({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = UHelperFunctions.isDarkMode(context);
    return Container(
      width: 310,
      padding: EdgeInsets.all(1),
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(USizes.productImageRadius),
          color:dark ? UColors.darkerGrey
              : UColors.lightContainer
      ),
    child: Row(
      children: [
        // Thumbnail
        URoundedContainer(
          height: 120,
          padding: EdgeInsets.all(8),
          backgroundColor: dark ? UColors.dark : UColors.light,
          child: Stack(
            children: [
              // Image
              SizedBox( height: 120, width: 120,
                  child: URoundedImage(imageUrl: UImages.shirt1, applyImageRadius: true)),

              Positioned(
                top: 12,
                child: URoundedContainer(
                  radius: USizes.sm,
                  backgroundColor: UColors.secondary.withOpacity(0.8),
                  padding: EdgeInsets.symmetric(horizontal: USizes.sm,
                      vertical: USizes.xs),
                  child: Text('25%', style: Theme.of(context).textTheme.labelLarge!.
                  apply(color: Colors.black),),
                ),
              ),

              // -- Favourite Icon Button
              Positioned(
                  top: 0, right: 0,
                  child: UCircularIcon(
                    icon:Iconsax.heart5, color: Colors.red,))

            ],
          ),
        ),
        // -- Details 
        SizedBox(
          width: 172,
          child: Padding(
            padding:EdgeInsets.only(top: 8, left: 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Column(
                  children: [
                    UProductTitleText(title: 'Light green nike sleeve less shirt', smallSize: true),
                    SizedBox(height: 8),
                    UBrandTitleWithVerifiedIcon(title:'Nike'),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Flexible(child: UProductPriceText(price: '234')),
                    Spacer(),
                    ///-- Add to Cart Button
                    GestureDetector(
                      onTap: (){},
                      child: Container(
                          decoration: BoxDecoration(
                            color: UColors.dark,
                            boxShadow: [UShadowStyle.verticalProductShadow],
                            borderRadius: BorderRadius.only(
                                topLeft: Radius.circular(USizes.cardRadiusMd),
                                bottomRight: Radius.circular(USizes.productImageRadius)),
                          ),
                          child:SizedBox(
                              height: 32 * 1.2,
                              width: 32 * 1.2,
                              child: Center(child: Icon(Iconsax.add,color:UColors.white,)))

                      ),
                    ),
                  ],
                )
              ],
            ),
          ),
        )
      ],
    ),);
  }
}
