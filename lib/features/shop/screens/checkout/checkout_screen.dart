import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:usahmaaz/features/shop/screens/checkout/widget/billing_address_section.dart';
import 'package:usahmaaz/features/shop/screens/checkout/widget/billing_amount_section.dart';
import 'package:usahmaaz/features/shop/screens/checkout/widget/billing_payment_section.dart';
import '../../../../../common/widget/appbar/u_app_bar.dart';
import '../../../../../common/widget/custom_shapes/containers/u_rounded_container.dart';
import '../../../../../common/widget/product/cart/coupon_widget.dart';
import '../../../../../common/widget/success_screen/success_screen.dart';
import '../../../../../navigation_menu.dart';
import '../../../../../utils/constants/colors.dart';
import '../../../../../utils/constants/image_strings.dart';
import '../../../../../utils/helpers/helper_functions.dart';
import '../cart/widget/cart_items_widget.dart';

class CheckoutScreen extends StatelessWidget {
  const CheckoutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = UHelperFunctions.isDarkMode(context);
    return Scaffold(
      appBar: UAppBar(
        showBackArrow: true,
        title: Text('Check Out', style: Theme.of(context).textTheme.headlineSmall),
      ),
      body: SingleChildScrollView(
        child: Padding(padding: EdgeInsets.all(24),
        child: Column(
          children: [
            // --- Items in Cart
            CartItemsWidget(showAddRemoveButton: false),
            SizedBox(height: 32),

            //--- Coupon TextField
            UCouponCode(),
            SizedBox(height: 32),
            URoundedContainer(
              showBorder: true,
              padding: EdgeInsets.all(16),
              backgroundColor: dark ? UColors.black : Colors.white,
              child: Column(
                children: [
                  // -- Pricing
                  BillingAmountSection(),
                  SizedBox(height: 16),
                  // -- Divider
                  Divider(),
                  SizedBox(height: 16),

                  // -- Payment Methods
                  BillingPaymentSection(),
                  SizedBox(height: 16),

                  // -- Address
                  BillingAddressSection(),
                ],
              ),
            )
          ],
        ),),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(24),
        child: ElevatedButton(onPressed: ()=> Get.to(()=> SuccessScreen(
            image: UImages.staticSuccessIllustration, 
            title: 'Payment Success', 
            subtitle: 'Your item will be shipped soon', 
            onPressed: ()=> Get.offAll(()=> NavigationMenu()))),
            child: Text('\$ 345')),
      ),
    );
  }
}


