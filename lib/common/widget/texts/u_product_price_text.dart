import 'package:flutter/material.dart';

class UProductPriceText extends StatelessWidget {
  const UProductPriceText({
    super.key,
    required this.price,
    this.isLarge = false,
    this.currencySign = '',
    this.maxLines = 1,
    this.lineThrough = false,
  });

  final String price, currencySign;
  final int maxLines;
  final bool isLarge, lineThrough;

  @override
  Widget build(BuildContext context) {
    return Text(
      currencySign + price,
      maxLines: maxLines,
      overflow: TextOverflow.ellipsis,
      style: _getTextStyle(context, isLarge, lineThrough),
    );
  }

  TextStyle _getTextStyle(BuildContext context, bool isLarge, bool lineThrough) {
    if (isLarge) {
      return Theme.of(context).textTheme.headlineSmall!.apply(
        decoration: lineThrough ? TextDecoration.lineThrough : null,
      );
    } else {
      return Theme.of(context).textTheme.titleMedium!.apply(
        decoration: lineThrough ? TextDecoration.lineThrough : null,
      );
    }
  }
}