import 'package:flutter/material.dart';
import '../../../utils/constants/sizes.dart';
import '../../../utils/helpers/helper_functions.dart';

class UCircularIcon extends StatelessWidget {
  const UCircularIcon({
    super.key,
    this.width,
    this.height,
    this.color,
    this.onPressed,
    this.size = USizes.lg,
    this.backgroundColor,
    required this.icon,
    this.isPressed = false,
    this.defaultColor = Colors.grey,
    this.pressedColor = Colors.red,
  });

  final double? width, height, size;
  final IconData icon;
  final Color? color;
  final Color? backgroundColor;
  final VoidCallback? onPressed;
  final bool isPressed;
  final Color defaultColor;
  final Color pressedColor;

  @override
  Widget build(BuildContext context) {
    final bool dark = UHelperFunctions.isDarkMode(context);
    final Color iconColor = isPressed ? pressedColor : defaultColor;
    return Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        color: backgroundColor != null
            ? backgroundColor!
            : dark
            ? Colors.black.withValues(alpha: 0.9)
            : Colors.white.withValues(alpha: 0.9),
        borderRadius: BorderRadius.circular(100),
      ),
      child: Center(
        child: IconButton(
          onPressed: onPressed,
          icon: Icon(icon, color: iconColor, size: size),
        ),
      ),
    );
  }
}
