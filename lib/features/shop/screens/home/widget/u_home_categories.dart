import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../../../common/widget/image_text_widget/vertical_image_text.dart';
import '../../../../../../utils/constants/image_strings.dart';
import '../../sub_category/sub_category_screen.dart';

class UHomeCategories extends StatelessWidget {
  const UHomeCategories({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 100,
      child: ListView.builder(
          shrinkWrap: true,
          itemCount: 7,
          scrollDirection: Axis.horizontal,
          itemBuilder: (_, context){
            return UVerticalImageText(image: UImages.animalIcon, title: 'Animal',
              onTap:()=> Get.to(()=>SubCategoryScreen()),
            );
          }
      ),
    );
  }
}