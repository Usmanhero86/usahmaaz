import 'package:flutter/material.dart';

class URatingsProgressIndicator extends StatelessWidget {
  const URatingsProgressIndicator({
    super.key,
    required this.text,
    required this.value,
    required this.productId, // Add productId parameter
  });

  final String text;
  final double value;
  final String productId;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          flex: 1,
          child: Text(text, style: Theme.of(context).textTheme.bodyMedium),
        ),
        Expanded(
          flex: 11,
          child: SizedBox(
            width: MediaQuery.of(context).size.width * 0.8,
            child: LinearProgressIndicator(
              value: value,
              minHeight: 11,
              backgroundColor: const Color(0xff9D9D9D),
              borderRadius: BorderRadius.circular(7),
              valueColor: const AlwaysStoppedAnimation(Color(0xFFFFA41B)),
            ),
          ),
        ),
      ],
    );
  }
}