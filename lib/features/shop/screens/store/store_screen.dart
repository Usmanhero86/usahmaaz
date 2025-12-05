import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:usahmaaz/features/shop/screens/store/widget/category_tab.dart';
import '../../../../../common/widget/appbar/u_app_bar.dart';
import '../../../../../common/widget/appbar/u_tab_bar.dart';
import '../../../../../common/widget/brands/u_brand_card.dart';
import '../../../../../common/widget/custom_shapes/containers/search_container.dart';
import '../../../../../common/widget/layouts/grid_layout.dart';
import '../../../../../common/widget/product_cart/cart_menu_icon.dart';
import '../../../../../common/widget/texts/section_heading.dart';
import '../../../../../utils/helpers/helper_functions.dart';
import '../../../../common/widget/product/product_card/u_product_card_vertical.dart';
import '../../../../utils/constants/sizes.dart';
import '../../../../providers/product_provider.dart';
import '../brand/all_brand.dart';
import '../brand/brand_product.dart';

class StoreScreen extends StatelessWidget {
  const StoreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = UHelperFunctions.isDarkMode(context);
    final screenWidth = MediaQuery.of(context).size.width;

    return Consumer<ProductProvider>(
      builder: (context, controller, child) {
        return DefaultTabController(
          length: 3,
          child: Scaffold(
            appBar: UAppBar(
              title: Text(
                'Store',
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              actions: [UCartCounterIcon(onPressed: () {})],
            ),
            body: controller.isShowingSearchResults
                ? _buildSearchResults(controller, context)
                : _buildStoreContent(controller, isDark, screenWidth, context),
          ),
        );
      },
    );
  }

  // Normal store content with tabs
  Widget _buildStoreContent(
    ProductProvider controller,
    bool isDark,
    double screenWidth,
    BuildContext context,
  ) {
    return NestedScrollView(
      headerSliverBuilder: (_, innerBoxIsScrolled) {
        return [
          SliverAppBar(
            automaticallyImplyLeading: false,
            pinned: true,
            floating: true,
            backgroundColor: isDark ? Colors.black : Colors.white,
            expandedHeight: screenWidth < 600 ? 400 : 440,
            flexibleSpace: Padding(
              padding: EdgeInsets.all(screenWidth < 600 ? 16 : 24),
              child: ListView(
                physics: const NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                children: [
                  // --- Search Bar
                  SizedBox(height: USizes.spaceBtnItems),
                  USearchContainer(
                    text: 'Search in Store',
                    showBorder: true,
                    showBackground: false,
                    padding: EdgeInsets.zero,
                    onSearchChanged: (value) {
                      if (value.length >= 2) {
                        controller.searchProducts(value);
                      } else if (value.isEmpty) {
                        controller.clearSearch();
                      }
                    },
                    onSearchSubmitted: (value) {
                      if (value.trim().isNotEmpty) {
                        controller.performInstantSearch(value);
                      }
                    },
                  ),
                  SizedBox(height: USizes.spaceBtnSections),

                  //-- featured brands
                  USectionHeading(
                    title: 'Featured Brands',
                    onPressed: () => Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const AllBrand()),
                    ),
                  ),
                  SizedBox(height: USizes.spaceBtnItems / 1.5),

                  // Dynamic Brands Grid
                  _buildBrandsGrid(context),
                ],
              ),
            ),
            // --Tabs
            bottom: UTabBar(
              tabs: [
                Tab(child: Text('Caps', textAlign: TextAlign.center)),
                Tab(child: Text('BedSheets', textAlign: TextAlign.center)),
                Tab(child: Text('Incense', textAlign: TextAlign.center)),
              ],
            ),
          ),
        ];
      },
      body: TabBarView(
        children: [
          CategoryTab(category: 'Caps'),
          CategoryTab(category: 'BedSheets'),
          CategoryTab(category: 'Incense'),
        ],
      ),
    );
  }

  // Separate method for brands grid with proper Consumer usage
  Widget _buildBrandsGrid(BuildContext context) {
    return Consumer<ProductProvider>(
      builder: (context, provider, child) {
        if (provider.isLoading) {
          return const Center(child: CircularProgressIndicator());
        }

        final featuredBrands = provider.featuredBrands;

        if (featuredBrands.isEmpty) {
          return const Center(child: Text('No brands available'));
        }

        return UGridLayout(
          itemCount: featuredBrands.length,
          mainAxisExtent: 80,
          itemBuilder: (_, index) {
            final brand = featuredBrands[index];
            return GestureDetector(
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => BrandProduct(brand: brand)),
              ),
              child: UBrandCard(
                showBorder: true,
                title: brand.name,
                productsNo: '${brand.productsCount ?? 0} Products',
                image: brand.image,
              ),
            );
          },
        );
      },
    );
  }

  // Enhanced search results screen
  Widget _buildSearchResults(ProductProvider controller, BuildContext context) {
    return Column(
      children: [
        // Search header
        Consumer<ProductProvider>(
          builder: (context, provider, child) => Container(
            color: UHelperFunctions.isDarkMode(context)
                ? Colors.black
                : Colors.white,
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
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: Colors.grey[600],
                        ),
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
        ),
        const Divider(height: 1),

        // Enhanced search results content
        Expanded(
          child: Consumer<ProductProvider>(
            builder: (context, provider, child) {
              if (provider.isSearching) {
                return const Center(child: CircularProgressIndicator());
              }

              if (provider.searchResults.isEmpty) {
                return Center(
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
                      _buildSearchSuggestions(context),
                      const SizedBox(height: USizes.spaceBtnItems),
                      ElevatedButton(
                        onPressed: () => provider.clearSearch(),
                        child: const Text('Clear Search'),
                      ),
                    ],
                  ),
                );
              }

              return ListView(
                padding: const EdgeInsets.all(USizes.defaultSpace),
                children: [
                  // Results summary
                  _buildResultsSummary(context),
                  const SizedBox(height: USizes.spaceBtnItems),

                  // Products grid - Show ALL related products
                  UGridLayout(
                    itemCount: provider.searchResults.length,
                    itemBuilder: (_, index) => UProductCardVertical(
                      product: provider.searchResults[index],
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ],
    );
  }

  // Results summary widget
  Widget _buildResultsSummary(BuildContext context) {
    return Consumer<ProductProvider>(
      builder: (context, provider, child) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Showing ${provider.searchResults.length} related items',
            style: Theme.of(context).textTheme.bodyLarge,
          ),
          const SizedBox(height: 4),
          Text(
            'Products, brands, and categories related to "${provider.searchTextController.text}"',
            style: Theme.of(
              context,
            ).textTheme.bodyMedium?.copyWith(color: Colors.grey[600]),
          ),
        ],
      ),
    );
  }

  // Search suggestions widget
  Widget _buildSearchSuggestions(BuildContext context) {
    final popularSearches = [
      'Caps',
      'BedSheets',
      'Incense',
      'Sports',
      'Fashion',
    ];

    return Consumer<ProductProvider>(
      builder: (context, provider, child) => Column(
        children: [
          Text(
            'Popular searches:',
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: popularSearches
                .map(
                  (search) => Chip(
                    label: Text(search),
                    onDeleted: () {
                      provider.searchTextController.text = search;
                      provider.performInstantSearch(search);
                    },
                  ),
                )
                .toList(),
          ),
        ],
      ),
    );
  }
}
