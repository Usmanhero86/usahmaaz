import 'package:flutter/material.dart';
import 'package:usahmaaz/features/shop/screens/product_reviews/widgets/u_overall_product_ratings.dart';
import 'package:usahmaaz/features/shop/screens/product_reviews/widgets/user_review_card.dart';
import '../../../../../common/widget/appbar/u_app_bar.dart';
import '../../../../../common/widget/product/ratings/u_rating_indicator.dart';
import '../../../../../utils/constants/sizes.dart';
import '../../../../../utils/constants/text_strings.dart';

class ProductReviewScreen extends StatelessWidget {
  const ProductReviewScreen({super.key, required this.productId});
  final String productId;


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: UAppBar(
        showBackArrow: true,
        title: Text('Reviews And Ratings',style: Theme.of(context).textTheme.headlineMedium,),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding:  EdgeInsets.all(USizes.defaultSpace),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(UText.t1),
              SizedBox(height: USizes.spaceBtnItems),

              //-- Overall product Ratings
              UOverallProductRatings(productId: productId,),
              URatingBarIndicator(rating: 3.5),
              Text('17,234', style: Theme.of(context).textTheme.bodySmall),
              SizedBox(height: USizes.spaceBtnSections),

              // -- User review list
              UserReviewCard(productId: productId),
              UserReviewCard(productId: productId),
              UserReviewCard(productId: productId),
            ],
          ),
        ),
      ),
    );
  }
}






