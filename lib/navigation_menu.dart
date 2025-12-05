import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:iconsax/iconsax.dart';
import 'package:usahmaaz/utils/constants/colors.dart';
import 'package:usahmaaz/utils/helpers/helper_functions.dart';
import 'providers/navigation_provider.dart';

class NavigationMenu extends StatelessWidget {
  const NavigationMenu({super.key});

  @override
  Widget build(BuildContext context) {
    final darkMode = UHelperFunctions.isDarkMode(context);

    return Scaffold(
      body: Consumer<NavigationProvider>(
        builder: (context, navigationProvider, child) {
          return navigationProvider.currentScreen;
        },
      ),
      bottomNavigationBar: Consumer<NavigationProvider>(
        builder: (context, navigationProvider, child) {
          return NavigationBar(
            height: 80,
            elevation: 0,
            backgroundColor: darkMode ? UColors.black : UColors.white,
            indicatorColor: darkMode
                ? UColors.white.withValues(alpha: 0.1)
                : UColors.black.withValues(alpha: 0.1),
            selectedIndex: navigationProvider.selectedIndex,
            onDestinationSelected: (index) {
              navigationProvider.updateIndex(index);
            },
            destinations: const [
              NavigationDestination(icon: Icon(Iconsax.home), label: 'Home'),
              NavigationDestination(icon: Icon(Iconsax.shop), label: 'Store'),
              NavigationDestination(icon: Icon(Iconsax.heart),label: 'WishList'),
              NavigationDestination(icon: Icon(Iconsax.user), label: 'Profile'),
            ],
          );
        },
      ),
    );
  }
}
