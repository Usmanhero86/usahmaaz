import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import '../../../../utils/constants/colors.dart';
import '../../../../utils/constants/sizes.dart';
import '../../../../utils/device/device_utility.dart';
import '../../../../utils/helpers/helper_functions.dart';

class USearchContainer extends StatelessWidget {
  const USearchContainer({
    super.key,
    this.onTap,
    this.padding = const EdgeInsets.symmetric(horizontal: 24),
    required this.text,
    this.showBorder = true,
    this.showBackground = true,
    this.icon = Iconsax.search_normal,
  });

  final String text;
  final IconData? icon;
  final VoidCallback? onTap;
  final bool showBackground, showBorder;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    final dark = UHelperFunctions.isDarkMode(context);
    return GestureDetector(
      onTap:onTap,
      child: Padding(
        padding: padding,
        child: Container(
          width: UDeviceUtils.getScreenWidth(context),
          padding: EdgeInsets.all(USizes.md),
          decoration: BoxDecoration(
              color: showBackground
                  ? dark
                  ? UColors.dark
                  : Colors.grey[100]
                  : Colors.transparent,
              borderRadius: BorderRadius.circular(16),
              border: showBorder
                  ? Border.all(color: UColors.grey)
                  : null
          ),
          child: Row(children: [
            Icon(icon, color: dark ? UColors.darkerGrey : Colors.grey),
            SizedBox(width: USizes.spaceBtnItems),
            Text(text,style: Theme.of(context).textTheme.bodySmall)
          ],),
        ),
      ),
    );
  }
}