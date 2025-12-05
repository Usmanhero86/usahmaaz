import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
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
import '../../../../../providers/cart_provider.dart';
import '../cart/widget/cart_items_widget.dart';

class CheckoutScreen extends StatelessWidget {
  const CheckoutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = UHelperFunctions.isDarkMode(context);

    return Scaffold(
      appBar: UAppBar(
        showBackArrow: true,
        title: Text(
          'Check Out',
          style: Theme.of(context).textTheme.headlineSmall,
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              // --- Items in Cart
              const CartItemsWidget(showAddRemoveButton: false),
              const SizedBox(height: 32),

              //--- Coupon TextField
              const UCouponCode(),
              const SizedBox(height: 32),

              URoundedContainer(
                showBorder: true,
                padding: const EdgeInsets.all(16),
                backgroundColor: dark ? UColors.black : Colors.white,
                child: const Column(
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
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: Consumer<CartProvider>(
        builder: (context, cartController, child) {
          if (cartController.cartItems.isEmpty) {
            return const SizedBox.shrink();
          }

          return Padding(
            padding: const EdgeInsets.all(24),
            child: ElevatedButton(
              onPressed: () => Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                  builder: (_) => SuccessScreen(
                    image: UImages.staticSuccessIllustration,
                    title: 'Payment Success',
                    subtitle: 'Your item will be shipped soon',
                    onPressed: () {
                      // Clear cart after successful purchase
                      cartController.clearCart();
                      Navigator.pushAndRemoveUntil(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const NavigationMenu(),
                        ),
                        (route) => false,
                      );
                    },
                  ),
                ),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: UColors.primaryColor,
                padding: const EdgeInsets.symmetric(vertical: 16),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Checkout - ',
                    style: Theme.of(
                      context,
                    ).textTheme.bodyLarge?.apply(color: Colors.white),
                  ),
                  Text(
                    '\$${cartController.orderTotal.toStringAsFixed(2)}',
                    style: Theme.of(
                      context,
                    ).textTheme.headlineSmall?.apply(color: Colors.white),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
