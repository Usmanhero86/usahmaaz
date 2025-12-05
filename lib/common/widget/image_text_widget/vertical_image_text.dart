import 'package:flutter/material.dart';
import '../../../utils/constants/colors.dart';
import '../../../utils/constants/sizes.dart';
import '../../../utils/helpers/helper_functions.dart';

class UVerticalImageText extends StatelessWidget {
  const UVerticalImageText({
    super.key,
    this.onTap,
    required this.image,
    required this.title,
    this.backgroundColor = Colors.white,
    this.textColor = Colors.white,
  });
  final String image, title;
  final Color? backgroundColor;
  final Color textColor;
  final void Function()? onTap;

  @override
  Widget build(BuildContext context) {
    final dark = UHelperFunctions.isDarkMode(context);
    return GestureDetector(
        onTap: onTap,
        child: Padding(
          padding: EdgeInsets.only(right: USizes.spaceBtnItems),
          child: Column(
            children: [
              // -- Header
              Container(
                height: 56,
                width: 56,
                padding: EdgeInsets.zero,
                decoration: BoxDecoration(
                    color: backgroundColor ?? (dark ? UColors.black : UColors.white),
                    borderRadius: BorderRadius.circular(100)
                ),
                child: ClipOval(
                  child: Image(
                    image: AssetImage(image),
                    fit: BoxFit.cover,
                    width: 56,
                    height: 56,
                  ),
                ),
              ),

              // Text
              SizedBox(height: USizes.spaceBtnItems / 2),
              SizedBox(width: 53, child: Text(title,style: TextStyle(color: textColor),
                maxLines: 1, overflow: TextOverflow.ellipsis,))
            ],
          ),)
    );
  }
}