import 'package:flutter/material.dart';
import 'package:readmore/readmore.dart';

import '../../../../../../common/widget/custom_shapes/containers/u_rounded_container.dart';
import '../../../../../../common/widget/product/ratings/u_rating_indicator.dart';
import '../../../../../../utils/constants/colors.dart';
import '../../../../../../utils/constants/image_strings.dart';
import '../../../../../../utils/constants/text_strings.dart';
import '../../../../../../utils/helpers/helper_functions.dart';

class UserReviewCard extends StatelessWidget {
  const UserReviewCard({super.key, required this.productId});
  final String productId;




  @override
  Widget build(BuildContext context) {
    final dark = UHelperFunctions.isDarkMode(context);
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                CircleAvatar(backgroundImage: AssetImage(UImages.userIcon)),
                SizedBox(width: 16),
                Text('Salma Gambo', style: Theme.of(context).textTheme.titleLarge),
              ],
            ),
            IconButton(onPressed: (){}, icon: Icon(Icons.more_vert))
          ],
        ),
        SizedBox(height: 16),
        
        // -- Review
        Row(
          children: [
            URatingBarIndicator(rating: 4.5),
            SizedBox(width: 16),
            Text('30 July, 2025',style: Theme.of(context).textTheme.bodyMedium )
          ],
        ),
        SizedBox(height: 16),
        ReadMoreText(
          UText.rm1,
          trimMode: TrimMode.Line,
          trimLines: 1,
          trimExpandedText: 'show less',
          trimCollapsedText: 'show more',
          moreStyle: TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: Colors.blue),
          lessStyle: TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: Colors.blue),
        ),
        SizedBox(height: 16),

        //-- Company Review
        URoundedContainer(
          backgroundColor: dark ? UColors.darkerGrey : Colors.grey,
          child: Padding(padding: EdgeInsets.all(16),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                Text('USAHMAAZ Stores', style: Theme.of(context).textTheme.titleMedium),
                Text('30 July, 2025', style: Theme.of(context).textTheme.bodyMedium),
              ],
              ),
              SizedBox(height: 16),
              ReadMoreText(
                UText.rm1,
                trimMode: TrimMode.Line,
                trimLines: 1,
                trimExpandedText: 'show less',
                trimCollapsedText: 'show more',
                moreStyle: TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: Colors.blue),
                lessStyle: TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: Colors.blue),
              ),
            ],
          ),),
        ),
        SizedBox(height: 32),
      ],
    );
  }
}
