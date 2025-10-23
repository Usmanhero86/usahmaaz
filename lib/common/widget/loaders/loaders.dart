import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

import '../../../utils/constants/colors.dart';
import '../../../utils/helpers/helper_functions.dart';


class Loaders {
  static  hideSnackBar()=> ScaffoldMessenger.of(Get.context!).hideCurrentSnackBar();

   static void customToast({required message}){
    ScaffoldMessenger.of(Get.context!).showSnackBar(
     SnackBar(
       elevation: 0,
         duration: Duration(seconds:3),
         backgroundColor: Colors.transparent,
         content: Container(
           padding: EdgeInsets.all(12),
           margin: EdgeInsets.symmetric(horizontal: 30),
           decoration: BoxDecoration(
             borderRadius: BorderRadius.circular(30),
             color: UHelperFunctions.isDarkMode(Get.context!)
               ? UColors.darkerGrey.withOpacity(0.9)
                 : UColors.grey.withOpacity(0.9)
           ),
         )),
    );
  }


  static successSnackBar({required title, message = "", duration = 3}){
    Get.snackbar(
        title,
        message,
      isDismissible: true,
      shouldIconPulse: true,
      colorText: Colors.white,
      backgroundColor: UColors.primaryColor,
      snackPosition: SnackPosition.BOTTOM,
      duration: Duration(seconds: duration),
      margin: EdgeInsets.all(10),
      icon: Icon(Iconsax.check, color: Colors.white)
    );
  }

  static  warningSnackBar({required title, message = ""}){
    Get.snackbar(
        title,
        message,
        isDismissible: true,
        shouldIconPulse: true,
        colorText: Colors.white,
        backgroundColor: Colors.orange,
        snackPosition: SnackPosition.BOTTOM,
        duration: Duration(seconds: 3),
        margin: EdgeInsets.all(20),
        icon: Icon(Iconsax.warning_2, color: Colors.white)
    );
  }

  static  errorSnackBar({required title, message = ""}){
    Get.snackbar(
        title,
        message,
        isDismissible: true,
        shouldIconPulse: true,
        colorText: Colors.white,
        backgroundColor: Colors.red.shade600,
        snackPosition: SnackPosition.BOTTOM,
        duration: Duration(seconds: 3),
        margin: EdgeInsets.all(20),
        icon: Icon(Iconsax.warning_2, color: Colors.white)
    );
  }

}