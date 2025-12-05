import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../../../common/widget/image_text_widget/vertical_image_text.dart';
import '../../../../../../utils/constants/image_strings.dart';
import '../../../../../../providers/product_provider.dart';
import '../../sub_category/sub_category_screen.dart';

class UHomeCategories extends StatelessWidget {
  const UHomeCategories({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<ProductProvider>(
      builder: (context, productProvider, child) {
        if (productProvider.isLoading) {
          return SizedBox(
            height: 100,
            child: Center(child: CircularProgressIndicator()),
          );
        }

        final categories = productProvider.categories;

        if (categories.isEmpty) {
          return SizedBox(
            height: 100,
            child: Center(child: Text('No categories found')),
          );
        }

        return SizedBox(
          height: 100,
          child: ListView.builder(
            shrinkWrap: true,
            itemCount: categories.length > 6 ? 6 : categories.length,
            scrollDirection: Axis.horizontal,
            itemBuilder: (_, index) {
              final category = categories[index];
              return UVerticalImageText(
                image: _getCategoryImage(category),
                title: category,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => SubCategoryScreen(category: category),
                    ),
                  );
                },
              );
            },
          ),
        );
      },
    );
  }

  // Map category names to appropriate images
  String _getCategoryImage(String category) {
    switch (category.toLowerCase()) {
      case 'caps':
      case 'hats':
        return UImages.cap;
      case 'bedsheets':
      case 'bedding':
        return UImages.bed;
      case 'incense':
        return UImages.incense;
      case 'sports':
      case 'sports shirts':
        return UImages.animalIcon;
      case 'electronics':
        return UImages.animalIcon;
      case 'fashion':
        return UImages.animalIcon;
      case 'home':
        return UImages.animalIcon;
      default:
        return UImages.animalIcon;
    }
  }
}
