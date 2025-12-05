import 'package:flutter/cupertino.dart';
import '../../utils/constants/colors.dart';

class UShadowStyle {
  static final verticalProductShadow = BoxShadow(
    color: UColors.darkGrey.withValues(alpha: 0.1),
    blurRadius: 50,
    spreadRadius: 7,
    offset: Offset(0, 2),
  );

  static final horizontalProductShadow = BoxShadow(
    color: UColors.darkGrey.withValues(alpha: 0.1),
    blurRadius: 50,
    spreadRadius: 7,
    offset: Offset(0, 2),
  );
}
