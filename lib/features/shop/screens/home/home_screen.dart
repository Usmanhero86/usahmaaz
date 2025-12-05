import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:usahmaaz/features/shop/screens/home/widget/u_home_categories.dart';
import 'package:usahmaaz/features/shop/screens/home/widget/u_promo_slider.dart';
import '../../../../../common/widget/custom_shapes/containers/primary_header_container.dart';
import '../../../../../common/widget/custom_shapes/containers/search_container.dart';
import '../../../../../common/widget/layouts/grid_layout.dart';
import '../../../../../common/widget/product/product_card/u_product_card_vertical.dart';
import '../../../../../common/widget/texts/section_heading.dart';
import '../../../../../utils/constants/sizes.dart';
import '../../../../../utils/helpers/helper_functions.dart';
import '../../../../../providers/product_provider.dart';
import '../all_product/all_product.dart';
import 'widget/home_appbar.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isSmallScreen = screenWidth < 600;

    return Scaffold(
      body: Consumer<ProductProvider>(
        builder: (context, productProvider, child) {
          // Show search results if user is searching from home screen
          if (productProvider.isShowingSearchResults) {
            return _buildSearchResults(context, productProvider);
          } else {
            // Show normal home content
            return _buildHomeContent(context, productProvider, isSmallScreen);
          }
        },
      ),
    );
  }

  // Normal home content
  Widget _buildHomeContent(
    BuildContext context,
    ProductProvider productProvider,
    bool isSmallScreen,
  ) {
    return SingleChildScrollView(
      child: Column(
        children: [
          UPrimaryHeaderContainer(
            child: Column(
              children: [
                // -- Header
                UHomeAppBar(),
                SizedBox(
                  height: isSmallScreen
                      ? USizes.spaceBtnItems
                      : USizes.spaceBtnSections,
                ),

                // -- SearchBar
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: USearchContainer(
                    text: 'Search in store',
                    showBorder: true,
                    showBackground: false,
                    padding: EdgeInsets.zero,
                    onSearchChanged: (value) {
                      if (value.length >= 2) {
                        productProvider.searchProducts(value);
                      } else if (value.isEmpty) {
                        productProvider.clearSearch();
                      }
                    },
                    onSearchSubmitted: (value) {
                      if (value.trim().isNotEmpty) {
                        productProvider.performInstantSearch(value);
                      }
                    },
                  ),
                ),

                SizedBox(
                  height: isSmallScreen
                      ? USizes.spaceBtnItems
                      : USizes.spaceBtnSections,
                ),

                // -- Categories
                Padding(
                  padding: EdgeInsets.only(left: isSmallScreen ? 16 : 24),
                  child: Column(
                    children: [
                      USectionHeading(
                        title: 'Popular Categories',
                        showActionButton: false,
                        textColor: Colors.white,
                      ),
                      SizedBox(height: USizes.spaceBtnItems),
                      UHomeCategories(),
                    ],
                  ),
                ),
                SizedBox(
                  height: isSmallScreen
                      ? USizes.spaceBtnItems
                      : USizes.spaceBtnSections,
                ),
              ],
            ),
          ),

          // Body content
          Padding(
            padding: EdgeInsets.all(
              isSmallScreen ? USizes.defaultSpace / 2 : USizes.defaultSpace,
            ),
            child: Column(
              children: [
                UPromoSlider(useApiImages: true),
                SizedBox(
                  height: isSmallScreen
                      ? USizes.spaceBtnItems
                      : USizes.spaceBtnSections,
                ),

                // -- Popular product
                USectionHeading(
                  title: 'Popular Products',
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => AllProduct()),
                    );
                  },
                ),
                SizedBox(height: USizes.spaceBtnItems),

                // Use products from controller - Show only 4 products
                UGridLayout(
                  itemCount: productProvider.homeScreenProducts.length,
                  itemBuilder: (_, index) => UProductCardVertical(
                    product: productProvider.homeScreenProducts[index],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Enhanced search results screen for home
  Widget _buildSearchResults(BuildContext context, ProductProvider provider) {
    final isDark = UHelperFunctions.isDarkMode(context);

    return Column(
      children: [
        // Search header
        Container(
          color: isDark ? Colors.black : Colors.white,
          padding: const EdgeInsets.all(USizes.defaultSpace),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Search Results',
                      style: Theme.of(context).textTheme.headlineSmall,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Found ${provider.searchResults.length} related items for "${provider.searchTextController.text}"',
                      style: Theme.of(
                        context,
                      ).textTheme.bodyMedium?.copyWith(color: Colors.grey[600]),
                    ),
                  ],
                ),
              ),
              IconButton(
                icon: const Icon(Icons.close),
                onPressed: () => provider.clearSearch(),
              ),
            ],
          ),
        ),
        const Divider(height: 1),

        // Enhanced search results content
        Expanded(
          child: provider.isSearching
              ? const Center(child: CircularProgressIndicator())
              : provider.searchResults.isEmpty
              ? Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.search_off, size: 64, color: Colors.grey[400]),
                      const SizedBox(height: USizes.spaceBtnItems),
                      Text(
                        'No results found',
                        style: Theme.of(context).textTheme.bodyLarge,
                      ),
                      const SizedBox(height: USizes.spaceBtnItems / 2),
                      Text(
                        'Try searching with different keywords',
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: Colors.grey[600],
                        ),
                      ),
                      const SizedBox(height: USizes.spaceBtnItems),
                      ElevatedButton(
                        onPressed: () => provider.clearSearch(),
                        child: const Text('Clear Search'),
                      ),
                    ],
                  ),
                )
              : ListView(
                  padding: const EdgeInsets.all(USizes.defaultSpace),
                  children: [
                    // Results summary
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Showing ${provider.searchResults.length} related items',
                          style: Theme.of(context).textTheme.bodyLarge,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Products related to "${provider.searchTextController.text}"',
                          style: Theme.of(context).textTheme.bodyMedium
                              ?.copyWith(color: Colors.grey[600]),
                        ),
                      ],
                    ),
                    const SizedBox(height: USizes.spaceBtnItems),

                    // Products grid
                    UGridLayout(
                      itemCount: provider.searchResults.length,
                      itemBuilder: (_, index) => UProductCardVertical(
                        product: provider.searchResults[index],
                      ),
                    ),
                  ],
                ),
        ),
      ],
    );
  }
}
