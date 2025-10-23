import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:readmore/readmore.dart';
import 'package:usahmaaz/features/shop/screens/product_details/widgets/product_attributes.dart';
import 'package:usahmaaz/features/shop/screens/product_details/widgets/product_meta_data.dart';
import 'package:usahmaaz/features/shop/screens/product_details/widgets/ratings_and_share.dart';
import 'package:usahmaaz/features/shop/screens/product_details/widgets/u_bottom_add_to_cart.dart';
import 'package:usahmaaz/features/shop/screens/product_details/widgets/u_product_image_slider.dart';
import '../../../../../common/widget/texts/section_heading.dart';
import '../../../../utils/constants/sizes.dart';
import '../product_reviews/product_review_screen.dart';
import '../../models/product_model.dart';

class ProductDetailScreen extends StatelessWidget {
 const  ProductDetailScreen({super.key, required this.product,
 });

  final ProductModel product;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            // --1 Product Image Slider - Pass product images
            UProductImageSlider(images: product.images),

            // --2 Product Details
            Padding(
              padding:  EdgeInsets.only(right: 24, left: 24, bottom: 24),
              child: Column(
                children: [
                  // -- Ratings and Share - Pass product ID for ratings
                  RatingsAndShare(productId: product.id),

                  // -- Price, Title, Stock, Brand - Pass product data
                  ProductMetaData(product: product),

                  // --Attributes - Pass product attributes
                  ProductAttributes(product: product),

                   SizedBox(height: USizes.spaceBtnSections),

                  // -- Checkout Button
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        // Add checkout logic here
                      },
                      child:  Text("Check Out"),
                    ),
                  ),

                   SizedBox(height: USizes.spaceBtnSections),

                  // -- Description - Use actual product description
                   USectionHeading(title: 'Description', showActionButton: false),
                   SizedBox(height: USizes.spaceBtnItems),
                  ReadMoreText(
                    product.description.isNotEmpty
                        ? product.description
                        : 'No description available for this product.',
                    trimMode: TrimMode.Line,
                    trimLines: 2,
                    trimCollapsedText: "Show more",
                    trimExpandedText: 'Less',
                    moreStyle:  TextStyle(fontSize: 14, fontWeight: FontWeight.w800),
                    lessStyle:  TextStyle(fontSize: 14, fontWeight: FontWeight.w800),
                  ),

                   SizedBox(height: USizes.spaceBtnSections),

                  // -- Reviews
                   Divider(),
                   SizedBox(height: USizes.spaceBtnItems),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                       USectionHeading(
                        title: 'Reviews (199)',
                        showActionButton: false,
                      ),
                      IconButton(
                        onPressed: () => Get.to(() => ProductReviewScreen(productId: product.id)),
                        icon:  Icon(Iconsax.arrow_right, size: 18),
                      ),
                    ],
                  ),

                   SizedBox(height: USizes.spaceBtnSections),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: UBottomAddToCart(product: product),
    );
  }
}