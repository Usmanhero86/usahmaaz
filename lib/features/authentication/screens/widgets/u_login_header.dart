import 'package:flutter/material.dart';
import '../../../../utils/constants/image_strings.dart';
import '../../../../utils/constants/sizes.dart';
import '../../../../utils/constants/text_strings.dart';
import '../../../../utils/helpers/helper_functions.dart';

class ULoginHeader extends StatelessWidget {
  const ULoginHeader({
    super.key,

  });



  @override
  Widget build(BuildContext context) {
    final dark = UHelperFunctions.isDarkMode(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        //Loin Header
        Image(image: AssetImage(
          dark ? UImages.lightAppLogo : UImages.darkAppLogo)
          ),
          Text(UText.loginTitle, 
          style: Theme.of(context).textTheme.headlineMedium),
    
          SizedBox(height: USizes.sm,),
    
          Text(UText.loginSubTitle, 
          style: Theme.of(context).textTheme.bodyMedium),
      ],
    );
  }
}