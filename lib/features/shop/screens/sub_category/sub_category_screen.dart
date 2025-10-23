import 'package:flutter/material.dart';
import '../../../../../common/widget/appbar/u_app_bar.dart';
import '../../../../../common/widget/image/u_rounded_image.dart';
import '../../../../../common/widget/product/product_card/u_product_card_horizontal.dart';
import '../../../../../common/widget/texts/section_heading.dart';
import '../../../../../utils/constants/image_strings.dart';

class SubCategoryScreen extends StatelessWidget {
  const SubCategoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:UAppBar(
        showBackArrow: true,
        title: Text('Sports', style: Theme.of(context).textTheme.headlineSmall),
      ),
      body: SingleChildScrollView(
        child: Padding(padding: EdgeInsets.all(24),
        child: Column(
          children: [
            URoundedImage(width: double.infinity,
                imageUrl: UImages.shirt1,
            applyImageRadius: true
            ),
            SizedBox(height: 32),

            // --- Sub Category
            Column(
              children: [
                // -- Heading
                USectionHeading(title: 'Sports shirts', onPressed: (){}),
                SizedBox(height: 8),
                SizedBox(
                  height: 120,
                  child: ListView.separated(
                    itemCount: 4,
                      scrollDirection: Axis.horizontal,
                      shrinkWrap: true,
                    separatorBuilder: (BuildContext context, int index) => SizedBox(width: 16),
                      itemBuilder: ( context, index) => UProductCardHorizontal(),
                  ),
                ),
              ],
            ),
          ],
        ),) ,
      ),
    );
  }
}
