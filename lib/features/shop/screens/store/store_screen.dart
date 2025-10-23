import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:usahmaaz/features/shop/screens/store/widget/category_tab.dart';
import '../../../../../common/widget/appbar/u_app_bar.dart';
import '../../../../../common/widget/appbar/u_tab_bar.dart';
import '../../../../../common/widget/brands/u_brand_card.dart';
import '../../../../../common/widget/custom_shapes/containers/search_container.dart';
import '../../../../../common/widget/layouts/grid_layout.dart';
import '../../../../../common/widget/product_cart/cart_menu_icon.dart';
import '../../../../../common/widget/texts/section_heading.dart';
import '../../../../../utils/helpers/helper_functions.dart';
import '../../../../utils/constants/sizes.dart';
import '../../controller/product_controller.dart';
import '../brand/all_brand.dart';

class StoreScreen extends StatelessWidget {
 const  StoreScreen({super.key});

  @override
  Widget build(BuildContext context) {

    return DefaultTabController(
      length: 5,
      child: Scaffold(
        appBar: UAppBar(
          title: Text('Store', style: Theme.of(context).textTheme.headlineMedium),
          actions: [
            UCartCounterIcon(onPressed: (){})
          ],
        ),
        body: NestedScrollView(
          headerSliverBuilder: (_, innerBoxIsScrolled) {
            return [
              SliverAppBar(
                automaticallyImplyLeading: false,
                pinned: true,
                floating: true,
                backgroundColor: UHelperFunctions.isDarkMode(context)
                    ? Colors.black : Colors.white,
                expandedHeight: 440,
                flexibleSpace: Padding(
                  padding:  EdgeInsets.all(24),
                  child: ListView(
                    physics:  NeverScrollableScrollPhysics(),
                    shrinkWrap: true,
                    children: [
                      // --- Search Bar
                       SizedBox(height: USizes.spaceBtnItems),
                       USearchContainer(
                        text: 'Search in Store',
                        showBorder: true,
                        showBackground: false,
                        padding: EdgeInsets.zero,
                      ),
                       SizedBox(height: USizes.spaceBtnSections),

                      //-- featured brands
                      USectionHeading(
                        title: 'Featured Brands',
                        onPressed: () => Get.to(() =>  AllBrand()),
                      ),
                       SizedBox(height: USizes.spaceBtnItems / 1.5),

                      UGridLayout(
                        itemCount: 4,
                        mainAxisExtent: 80,
                        itemBuilder: (_, index) => GestureDetector(
                          onTap: () {},
                          child:  SingleChildScrollView(
                            child: UBrandCard(
                              showBorder: true,
                              title: 'Nike',
                              productsNo: '27 Products',
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                // --Tabs
                bottom: UTabBar(
                  tabs: [
                     Tab(child: Text('Sports')),
                     Tab(child: Text('Furniture')),
                     Tab(child: Text('Electronics')),
                     Tab(child: Text('Clothes')),
                     Tab(child: Text('Cosmetics')),
                  ],
                ),
              ),
            ];
          },
          body: TabBarView(
            children: [
              CategoryTab(),
              CategoryTab(),
              CategoryTab(),
              CategoryTab(),
              CategoryTab(),
            ],
          ),
        ),
      ),
    );
  }
}