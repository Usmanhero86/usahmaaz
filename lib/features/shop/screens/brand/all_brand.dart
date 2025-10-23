import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../../common/widget/appbar/u_app_bar.dart';
import '../../../../../common/widget/brands/u_brand_card.dart';
import '../../../../../common/widget/layouts/grid_layout.dart';
import '../../../../../common/widget/texts/section_heading.dart';
import 'brand_product.dart';

class AllBrand extends StatelessWidget {
  const AllBrand({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: UAppBar(
        showBackArrow: true,
        title: Text('Brand', style: Theme.of(context).textTheme.headlineMedium),
      ),
      body: SingleChildScrollView(
        child: Padding(padding: EdgeInsets.all(24),
        child: Column(
          children: [
            ///--- Heading
            USectionHeading(title: 'Brand'),
            SizedBox(height: 16),

            ///--- Brands
            UGridLayout(
              mainAxisExtent: 80,
                itemCount: 10,
                itemBuilder: (_, index)=> UBrandCard(showBorder: true,
                    onTap: ()=> Get.to(()=> BrandProduct()),
                    title: 'Puma', productsNo: '4')
            )
          ],
        ),),
      ),
    );
  }
}
