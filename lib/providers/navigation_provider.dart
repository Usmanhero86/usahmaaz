import 'package:flutter/material.dart';
import '../features/authentication/personalisation/screens/settings/settings_screen.dart';
import '../features/shop/screens/home/home_screen.dart';
import '../features/shop/screens/store/store_screen.dart';
import '../features/shop/screens/wishlist/wishlist_screen.dart';

class NavigationProvider extends ChangeNotifier {
  int _selectedIndex = 0;

  int get selectedIndex => _selectedIndex;

  final List<Widget> screens = [
    HomeScreen(),
    StoreScreen(),
    WishlistScreen(),
    SettingsScreen(),
  ];

  Widget get currentScreen => screens[_selectedIndex];

  void updateIndex(int index) {
    if (_selectedIndex != index) {
      _selectedIndex = index;
      notifyListeners();
    }
  }
}
