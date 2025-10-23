import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:usahmaaz/common/widget/texts/u_brand_title_text.dart';
import '../../../utils/constants/colors.dart';
import '../../../utils/constants/enums.dart';
import '../../../utils/constants/sizes.dart';

class UBrandTitleWithVerifiedIcon extends StatelessWidget {
  const UBrandTitleWithVerifiedIcon({
    super.key,
    this.textColor,
    this.maxLines = 1,
    required this.title,
    this.textAlign = TextAlign.center,
    this.brandTextSize = TextSizes.small,
    this.iconColor = UColors.primaryColor,
  });

  final String title;
  final int maxLines;
  final TextAlign textAlign;
  final TextSizes brandTextSize;
  final Color? textColor, iconColor;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Flexible(
          child: UBrandTitleText(
            title: title,
            color: textColor,
            maxLines: maxLines,
            textAlign: textAlign,
            brandTextSize: brandTextSize,
          ),
        ),
        SizedBox(width: USizes.xs),
        Icon(Iconsax.verify5,color:iconColor,size:USizes.iconXs,)
      ],);
  }
}