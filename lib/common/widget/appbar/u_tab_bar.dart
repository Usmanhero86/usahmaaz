import 'package:flutter/material.dart';
import '../../../utils/constants/colors.dart';
import '../../../utils/device/device_utility.dart';
import '../../../utils/helpers/helper_functions.dart';

class UTabBar extends StatelessWidget implements PreferredSizeWidget {

 // if you want to add the background color to tabs, you have to
  // wrap them in Material Widget
  // to do that, we need [PreferredSized] widget and that is why we create a custom class
  const UTabBar({super.key, required this.tabs});

  final List<Widget> tabs;

  @override
  Widget build(BuildContext context) {
    final dark = UHelperFunctions.isDarkMode(context);
    return  Material(
      color: dark ? UColors.black : UColors.white,
      child: TabBar(
          tabs: tabs,
        isScrollable: true,
        indicatorColor: UColors.primaryColor,
        unselectedLabelColor: UColors.darkGrey,
        labelColor: dark ? UColors.white
            : UColors.primaryColor,
      ),
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(UDeviceUtils.getAppBarHeight());
}

