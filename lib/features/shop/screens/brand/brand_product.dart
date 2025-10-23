import 'package:flutter/material.dart';
import 'package:usahmaaz/features/shop/models/product_model.dart';

import '../../../../../common/widget/appbar/u_app_bar.dart';
import '../../../../../common/widget/brands/u_brand_card.dart';
import '../../../../../common/widget/product/sortable/u_sortable_product.dart';


class BrandProduct extends StatelessWidget {
  const BrandProduct({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: UAppBar(
        showBackArrow: true,
        title: Text('Adidas', style: Theme.of(context).textTheme.headlineMedium),
      ),
      body: SingleChildScrollView(
        scrollDirection: Axis.vertical,
        physics: AlwaysScrollableScrollPhysics(),
        child: Padding(padding: EdgeInsets.all(24),
        child: Column(
          children: [
            ///-- Brand Detail
            UBrandCard(showBorder: true, title: 'Adidas', productsNo: '25'),
            SizedBox(height: 32),

            USortableProducts(),
          ],
        ),),
      ),
    );
  }
}
