import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:iconsax/iconsax.dart';
import '../../../../../common/widget/appbar/u_app_bar.dart';
import '../../../../../common/widget/icons/u_circular_icon.dart';
import '../../../../../common/widget/layouts/grid_layout.dart';
import '../../../../common/widget/product/product_card/u_product_card_vertical.dart';
import '../../../../../providers/favorite_provider.dart';
import '../home/home_screen.dart';

class WishlistScreen extends StatelessWidget {
  const WishlistScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: UAppBar(
        title: Text(
          'Wishlist',
          style: Theme.of(context).textTheme.headlineMedium,
        ),
        actions: [
          UCircularIcon(
            icon: Iconsax.add,
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const HomeScreen()),
              );
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              Consumer<FavoriteProvider>(
                builder: (context, favoriteProvider, child) {
                  if (favoriteProvider.favoriteProducts.isEmpty) {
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
                    itemCount: favoriteProvider.favoriteProducts.length,
                    itemBuilder: (_, index) {
                      final product = favoriteProvider.favoriteProducts[index];
                      return UProductCardVertical(product: product);
                    },
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
