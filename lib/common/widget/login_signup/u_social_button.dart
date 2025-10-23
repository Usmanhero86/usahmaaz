import 'package:flutter/material.dart';

import '../../../utils/constants/colors.dart';
import '../../../utils/constants/image_strings.dart';
import '../../../utils/constants/sizes.dart';


class USocialButton extends StatelessWidget {
  const USocialButton({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          decoration: BoxDecoration(
            border: Border.all(color: UColors.grey),
            borderRadius: BorderRadius.circular(100),
          ),
          child: IconButton(
            onPressed: (){},
             icon: Image(
               fit: BoxFit.cover,
              width: USizes.iconMd,
              height: USizes.iconMd,
              image: AssetImage(
                UImages.google
              ))
             ),
        ),
    
        SizedBox(width: USizes.spaceBtnItems ),
    
        Container(
          decoration: BoxDecoration(
            border: Border.all(color: UColors.grey),
            borderRadius: BorderRadius.circular(100),
          ),
          child: IconButton(
            onPressed: (){},
             icon: Image(
               fit: BoxFit.cover,
              width: USizes.iconMd,
              height: USizes.iconMd,
              image: AssetImage(
                UImages.facebook
              ))
             ),
        ),
    
      ],
    );
  }
}

