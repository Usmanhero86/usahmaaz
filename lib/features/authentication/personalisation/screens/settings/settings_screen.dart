import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:iconsax/iconsax.dart';
import 'package:usahmaaz/features/shop/screens/cart/cart_screen.dart';
import '../../../../../common/widget/appbar/u_app_bar.dart';
import '../../../../../common/widget/custom_shapes/containers/primary_header_container.dart';
import '../../../../../common/widget/list_tile/settings_menu_file.dart';
import '../../../../../common/widget/list_tile/u_user_profile_tile.dart';
import '../../../../../common/widget/texts/section_heading.dart';
import '../../../../../utils/constants/sizes.dart';
import '../../../../../providers/profile_provider.dart';
import '../../../../../features/authentication/screens/login/login_screen.dart';
import '../../../../shop/screens/order/order_screen.dart';
import '../address/user_address_screen.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            // -- Header
            UPrimaryHeaderContainer(
              child: Column(
                children: [
                  UAppBar(
                    title: Text(
                      "Account",
                      style: Theme.of(
                        context,
                      ).textTheme.headlineMedium!.apply(color: Colors.white),
                    ),
                  ),

                  // -- User Profile
                  UUserprofileTile(),
                  SizedBox(height: USizes.spaceBtnSections),
                ],
              ),
            ),

            // -- Body
            Padding(
              padding: EdgeInsets.all(24),
              child: Column(
                children: [
                  // -- Account Settings
                  USectionHeading(
                    title: 'Account Settings',
                    showActionButton: false,
                  ),
                  SizedBox(height: 16),

                  SettingsMenuFile(
                    icon: Iconsax.safe_home,
                    title: "My Address",
                    subtitle: "Set shopping delivery address",
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => UserAddressScreen()),
                      );
                    },
                  ),
                  SettingsMenuFile(
                    icon: Iconsax.shopping_cart,
                    title: "My Cart",
                    subtitle: "Add, remove products and move to checkout",
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => CartScreen()),
                      );
                    },
                  ),
                  SettingsMenuFile(
                    icon: Iconsax.bag_tick,
                    title: "My Orders",
                    subtitle: "In progress and Completed Orders",
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => OrderScreen()),
                      );
                    },
                  ),
                  SettingsMenuFile(
                    icon: Iconsax.bank,
                    title: "Bank Account",
                    subtitle: "Withdraw balance to registered bank account",
                    onTap: () {},
                  ),
                  SettingsMenuFile(
                    icon: Iconsax.discount_shape,
                    title: "My Coupons",
                    subtitle: "List of all the discounted coupons",
                    onTap: () {},
                  ),
                  SettingsMenuFile(
                    icon: Iconsax.notification,
                    title: "Notifications ",
                    subtitle: "Set any kind of notification message",
                    onTap: () {},
                  ),
                  SettingsMenuFile(
                    icon: Iconsax.security_card,
                    title: "Account Privacy ",
                    subtitle: "Manage data usage and connected accounts",
                    onTap: () {},
                  ),

                  //-- App Settings
                  SizedBox(height: USizes.spaceBtnSections),
                  USectionHeading(
                    title: 'App Settings',
                    showActionButton: false,
                  ),
                  SizedBox(height: USizes.spaceBtnItems),
                  SettingsMenuFile(
                    icon: Iconsax.document_upload,
                    title: "Load Data",
                    subtitle: "Upload data to your cloud firebase",
                    onTap: () {},
                  ),
                  SettingsMenuFile(
                    icon: Iconsax.location,
                    title: "Geolocation ",
                    subtitle: "Set recommendation based on location",
                    trailing: Switch(value: true, onChanged: (value) {}),
                  ),
                  SettingsMenuFile(
                    icon: Iconsax.security_user,
                    title: "Safe Mode ",
                    subtitle: "Search result is safe for all ages",
                    trailing: Switch(value: false, onChanged: (value) {}),
                  ),
                  SettingsMenuFile(
                    icon: Iconsax.image,
                    title: "HD image quality",
                    subtitle: "Set image quality to be seen",
                    trailing: Switch(value: false, onChanged: (value) {}),
                  ),

                  // -- LogOut Button
                  SizedBox(height: USizes.spaceBtnSections),
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton(
                      onPressed: () => _showLogoutDialog(context),
                      child: Text('Log out'),
                    ),
                  ),
                  SizedBox(height: USizes.spaceBtnSections * .5),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          title: Text('Logout'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.logout, color: Colors.orange, size: 50),
              SizedBox(height: USizes.spaceBtnItems),
              Text(
                'Are you sure you want to logout?',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                context.read<ProfileProvider>().logout();
                Navigator.pop(dialogContext); // Close dialog
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (_) => LoginScreen()),
                  (_) => false,
                );
              },
              style: ElevatedButton.styleFrom(backgroundColor: Colors.orange),
              child: Text('Logout'),
            ),
          ],
        );
      },
    );
  }
}
