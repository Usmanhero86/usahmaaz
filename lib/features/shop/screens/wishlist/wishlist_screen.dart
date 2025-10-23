import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import '../../../../../common/widget/appbar/u_app_bar.dart';
import '../../../../../common/widget/icons/u_circular_icon.dart';
import '../../../../../common/widget/layouts/grid_layout.dart';
import '../../../../../common/widget/product/product_card/u_product_card_vertical.dart';
import '../../controller/favorite_controller.dart';
import '../home/home_screen.dart';

class WishlistScreen extends StatelessWidget {
  const WishlistScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final FavoriteController favoriteController = Get.find<FavoriteController>();

    return Scaffold(
      appBar: UAppBar(
        title: Text(
          'Wishlist',
          style: Theme.of(context).textTheme.headlineMedium,
        ),
        actions: [
          UCircularIcon(
            icon: Iconsax.add,
            onPressed: () => Get.to(() => const HomeScreen()),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              Obx(() {
                if (favoriteController.favoriteProducts.isEmpty) {
                  return const Center(
                    child: Column(
                      children: [
                        Icon(Iconsax.heart, size: 64, color: Colors.grey),
                        SizedBox(height: 16),
                        Text(
                          'Your wishlist is empty',
                          style: TextStyle(fontSize: 18, color: Colors.grey),
                        ),
                      ],
                    ),
                  );
                }

                return UGridLayout(
                  itemCount: favoriteController.favoriteProducts.length,
                  itemBuilder: (_, index) {
                    // Directly access the product from the list
                    final product = favoriteController.favoriteProducts[index];
                    return UProductCardVertical(product: product);
                  },
                );
              }),
            ],
          ),
        ),
      ),
    );
  }
}