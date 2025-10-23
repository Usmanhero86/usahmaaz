import 'package:flutter/material.dart';
import 'package:usahmaaz/common/widget/custom_shapes/curved_edges/u_custom_curved_edges.dart';

class UCurvedEdgeWidget extends StatelessWidget {
  const UCurvedEdgeWidget({super.key, required this.child,});
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return ClipPath(
        clipper: UCustomCurvedEdges(),
        child: child
    );
  }
}