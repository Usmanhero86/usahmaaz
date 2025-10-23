import 'package:flutter/material.dart';
import '../../../../../common/widget/appbar/u_app_bar.dart';
import '../../../../../common/widget/product/sortable/u_sortable_product.dart';

class AllProduct extends StatelessWidget {
  const AllProduct({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: UAppBar(
        title: Text('Popular Products', style: Theme.of(context).textTheme.headlineMedium),
        showBackArrow: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: USortableProducts(),
        ),
      ),
    );
  }
}