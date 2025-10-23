import 'package:flutter/material.dart';

import '../../../../../../common/widget/texts/section_heading.dart';

class BillingAddressSection extends StatelessWidget {
  const BillingAddressSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        USectionHeading(title: 'Shipping Address', buttonTitle: 'Change', onPressed: (){}),
        Text('West Africa', style: Theme.of(context).textTheme.bodyLarge),
        SizedBox(height: 16),
        Row(
          children: [
            Icon(Icons.phone, color: Colors.grey,size: 16),
            SizedBox(width: 16),
            Text('+234-803-7761-560', style: Theme.of(context).textTheme.bodyMedium),
          ],
        ),
        SizedBox(height: 16),
        Row(
          children: [
            Icon(Icons.location_history, color: Colors.grey,size: 16),
            SizedBox(width: 16),
            Text('State Library, Kano Central, Kano, Nigeria',
                style: Theme.of(context).textTheme.bodyMedium, softWrap: true,),
          ],
        ),
        SizedBox(height: 16),

      ],
    );
  }
}
