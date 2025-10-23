import 'package:flutter/material.dart';

import '../../../utils/constants/enums.dart';
import '../../../utils/constants/image_strings.dart';
import '../../../utils/constants/sizes.dart';
import '../../../utils/helpers/helper_functions.dart';
import '../custom_shapes/containers/u_rounded_container.dart';
import '../image/u_circular_image.dart';
import '../texts/u_brand_title_text_with_verified_icon.dart';

class UBrandCard extends StatelessWidget {
  const UBrandCard({
    super.key,
    this.onTap,
    this.showBorder = false,
    this.title,
    this.productsNo,
  });
  final bool showBorder;
  final String? title;
  final String? productsNo;
  final void Function()? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: URoundedContainer(
        padding: EdgeInsets.all(USizes.sm),
        showBorder: showBorder,
        backgroundColor:  Colors.grey.shade50,
        child: Row(
          children: [
            /// -- Icon
            Flexible(
              child: UCircularImage(
                isNetworkImage: false,
                image: UImages.clothIcon,
                backgroundColor: Colors.transparent,
              ),
            ),
            SizedBox(width: USizes.spaceBtnItems /2),

            //--- Text
            Expanded(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  UBrandTitleWithVerifiedIcon(
                      title: title!, brandTextSize: TextSizes.large),
                  Text(
                    productsNo!,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.labelMedium,
                  )
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}