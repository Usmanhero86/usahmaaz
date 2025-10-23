import 'package:flutter/material.dart';
import 'package:usahmaaz/common/widget/brands/u_brand_card.dart';
import '../../../utils/constants/colors.dart';
import '../../../utils/constants/sizes.dart';
import '../../../utils/helpers/helper_functions.dart';
import '../custom_shapes/containers/u_rounded_container.dart';

class UBrandShowcase extends StatelessWidget {
  const UBrandShowcase({
    super.key, required this.images,
  });
  final List<String> images;

  @override
  Widget build(BuildContext context) {
    return URoundedContainer(
      showBorder: true,
      borderColor: UColors.darkGrey,
      backgroundColor: Colors.transparent,
      padding: EdgeInsets.all(USizes.md),
      margin: EdgeInsets.only(bottom: USizes.spaceBtnItems),
      child: Column(
        children: [
          //-- Brands with products count
          UBrandCard(showBorder: false, title: 'Nike', productsNo: '25 Product',),
          SizedBox(height: USizes.spaceBtnItems),


          // -- Brands Top 3 Product Images
          Row(
              children:images.map((image)=> brandTopProductImageWidget(image, context)).toList()),

        ],
      ),
    );
  }

  Widget brandTopProductImageWidget(String image, context){
    return URoundedContainer(
      height: 100,
      backgroundColor: UHelperFunctions.isDarkMode(context)
          ? UColors.darkerGrey : UColors.white,
      margin: EdgeInsets.only(right: USizes.sm),
      padding: EdgeInsets.all(USizes.md),
      child: Image(image: AssetImage(image),
        fit: BoxFit.contain,),
    );
  }
}