import 'package:flutter/material.dart';
import '../../../../utils/constants/colors.dart';

class UCircularContainer extends StatelessWidget {
  const UCircularContainer({
    super.key,
    this.width = 400,
    this.height = 400,
    this.child,
    this.radius = 400,
    this.padding = 0,
    this.margin,
    this.backgroundColor = UColors.white,
  });
  final double? width, height;
  final double radius;
  final double padding;
  final EdgeInsets? margin;
  final Widget? child;
  final Color backgroundColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      width: width,
      padding: EdgeInsets.all(padding),
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(400),
          color: backgroundColor
      ),
      child: child,
    );
  }
}