import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import '../../../../utils/constants/colors.dart';
import '../../../../utils/constants/sizes.dart';
import '../../../../utils/device/device_utility.dart';
import '../../../../utils/helpers/helper_functions.dart';
import '../../controllers/onbording/controllers_onboarding.dart';

class OnBoardingNextButton extends StatelessWidget {
  const OnBoardingNextButton({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
   final dark = UHelperFunctions.isDarkMode(context); 
    return Positioned(
      right: USizes.defaultSpace,
      bottom: UDeviceUtils.getBottomNavigationBarHeight(),
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          shape: CircleBorder(),
          backgroundColor: dark ? UColors.primaryColor :  Colors.black
        ),
        onPressed: ()=> OnBoardingController.instance.nextPage(),
         child: Icon(Iconsax.arrow_right)
      )
    );
  }
}