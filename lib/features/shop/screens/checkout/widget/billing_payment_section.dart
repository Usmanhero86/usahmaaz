import 'package:flutter/material.dart';
import '../../../../../../common/widget/custom_shapes/containers/u_rounded_container.dart';
import '../../../../../../common/widget/texts/section_heading.dart';
import '../../../../../../utils/constants/colors.dart';
import '../../../../../../utils/constants/image_strings.dart';
import '../../../../../../utils/helpers/helper_functions.dart';


class BillingPaymentSection extends StatelessWidget {
  const BillingPaymentSection({super.key});

  @override
  Widget build(BuildContext context) {
    final dark =  UHelperFunctions.isDarkMode(context);
    return Column(
      children: [
        USectionHeading(title: 'Payment Method', buttonTitle: 'Change', onPressed: (){}),
        SizedBox(height: 8),
        Row(
          children: [
            URoundedContainer(
              width: 60, height: 35,
              backgroundColor: dark ? UColors.light : Colors.white,
              padding: EdgeInsets.all(8.0),
              child: Image(image: AssetImage(UImages.paypal), fit: BoxFit.contain),
            ),
            SizedBox(height: 8),
            Text('Paypal',style: Theme.of(context).textTheme.bodyLarge),

          ],
        )
      ],
    );
  }
}
