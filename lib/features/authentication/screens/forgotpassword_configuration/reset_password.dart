import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../utils/constants/image_strings.dart';
import '../../../../utils/constants/sizes.dart';
import '../../../../utils/constants/text_strings.dart';
import '../../../../utils/helpers/helper_functions.dart';

class ResetPassword extends StatelessWidget {
  const ResetPassword({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        actions: [
          IconButton(onPressed: ()=> Get.back(),
              icon: Icon(CupertinoIcons.clear))
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(padding: EdgeInsets.all(USizes.defaultSpace),
        child: Column(
          children: [
            // Image
            Image(image: AssetImage(UImages.deliveredEmailIllustration),
                width: UHelperFunctions.screenWidth() * 0.6),
            SizedBox(height: USizes.spaceBtnSections),

            // Title and Subtitle
            Text(UText.changeYourPasswordTitle,
                style: Theme.of(context).textTheme.headlineMedium,
                textAlign: TextAlign.center),
            SizedBox(height: USizes.spaceBtnItems),
            Text('support@mataafasaha.com',
                style: Theme.of(context).textTheme.labelLarge,
                textAlign: TextAlign.center),
            SizedBox(height: USizes.spaceBtnItems),
            Text(UText.changeYourPasswordSubTitle,
                style: Theme.of(context).textTheme.labelMedium,
                textAlign: TextAlign.center),
            SizedBox(height: USizes.spaceBtnItems),

            // Button
            SizedBox(width: double.infinity, child: ElevatedButton(
                onPressed: (){},
                child: Text(UText.done))),

            SizedBox(height: USizes.spaceBtnItems),

            // Button
            SizedBox(width: double.infinity, child: TextButton(
                onPressed: (){},
                child: Text(UText.resendEmail))),
          ],
        ),),
      ),
    );
  }
}
