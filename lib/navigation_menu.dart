import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:usahmaaz/utils/constants/colors.dart';
import 'package:usahmaaz/utils/helpers/helper_functions.dart';
import 'features/authentication/personalisation/screens/settings/settings_screen.dart';
import 'features/shop/screens/home/home_screen.dart';
import 'features/shop/screens/store/store_screen.dart';
import 'features/shop/screens/wishlist/wishlist_screen.dart';

class NavigationMenu extends StatelessWidget {
  const NavigationMenu({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(NavigationController());
    final darkMode = UHelperFunctions.isDarkMode(context);
    return Scaffold(
      body: Obx(()=> controller.screens[controller.selectedIndex.value]),
      bottomNavigationBar: Obx(
          ()=> NavigationBar(
          height: 80,
            elevation: 0,
            backgroundColor: darkMode ? UColors.black : UColors.white,
            indicatorColor: darkMode ? UColors.white.withOpacity(0.1) 
                : UColors.black.withOpacity(0.1),
            selectedIndex: controller.selectedIndex.value,
            onDestinationSelected: (index)=> controller.selectedIndex.value= index,
            destinations:[
              NavigationDestination(icon: Icon(Iconsax.home), label: 'Home'),
              NavigationDestination(icon: Icon(Iconsax.shop), label: 'Store'),
              NavigationDestination(icon: Icon(Iconsax.heart), label: 'WishList'),
              NavigationDestination(icon: Icon(Iconsax.user), label: 'Profile'),
            ]
        ),
      ),
    );
  }
}

class NavigationController extends GetxController{
  final Rx<int> selectedIndex = 0.obs;
  final screens = [
   HomeScreen(),
    StoreScreen(),
    WishlistScreen(),
    SettingsScreen()
  ];
}