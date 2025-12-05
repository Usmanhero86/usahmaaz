import 'package:flutter/material.dart';
import '../../../../utils/constants/colors.dart';
import '../curved_edges/curved_edges_widget.dart';
import 'circular_container.dart';

class UPrimaryHeaderContainer extends StatelessWidget {
  const UPrimaryHeaderContainer({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return UCurvedEdgeWidget(
      child: SafeArea(
        child: Container(
          color: UColors.primaryColor,
          padding: EdgeInsets.all(0),
          child: Stack(
            children: [
              // Background Custom Shapes
              Positioned(
                top: -150,
                right: -150,
                child: UCircularContainer(
                  backgroundColor: UColors.textWhite.withValues(alpha: 0.1),
                ),
              ),
              Positioned(
                top: 100,
                right: -300,
                child: UCircularContainer(
                  backgroundColor: UColors.textWhite.withValues(alpha: 0.1),
                ),
              ),
              child,
            ],
          ),
        ),
      ),
    );
  }
}
