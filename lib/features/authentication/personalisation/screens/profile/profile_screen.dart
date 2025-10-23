import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:usahmaaz/features/authentication/personalisation/screens/profile/widget/profile_menu.dart';
import '../../../../../common/widget/appbar/u_app_bar.dart';
import '../../../../../common/widget/image/u_circular_image.dart';
import '../../../../../common/widget/texts/section_heading.dart';
import '../../../../../utils/constants/image_strings.dart';
import '../../../../../utils/constants/sizes.dart';
import '../../controllers/profile_controller.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<ProfileController>();

    return Scaffold(
      appBar: UAppBar(
        showBackArrow: true,
        title: Text('Profile', style: Theme.of(context).textTheme.headlineMedium),
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return Center(child: CircularProgressIndicator());
        }

        final user = controller.user.value;

        return SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.all(USizes.defaultSpace),
            child: Column(
              children: [
                // --Profile Picture
                SizedBox(
                  width: double.infinity,
                  child: Column(
                    children: [
                      UCircularImage(
                        image: user.profilePicture.isNotEmpty
                            ? user.profilePicture
                            : UImages.userIcon,
                        width: 80,
                        height: 80,
                        isNetworkImage: user.profilePicture.isNotEmpty,
                      ),
                      SizedBox(height: USizes.spaceBtnItems),
                      TextButton(
                          onPressed: () {
                            // TODO: Implement profile picture change
                            Get.snackbar('Coming Soon', 'Profile picture change feature will be added soon');
                          },
                          child: Text('Change Profile Picture')
                      ),
                    ],
                  ),
                ),

                // --Details
                SizedBox(height: USizes.spaceBtnItems / 2),
                Divider(),
                SizedBox(height: USizes.spaceBtnItems),

                USectionHeading(title: 'Profile Information', showActionButton: false),
                SizedBox(height: USizes.spaceBtnItems),

                // User Information
                ProfileMenu(
                  onTap: () {
                    if (user.id.isNotEmpty) {
                      // Copy user ID to clipboard
                      // You can use clipboard package for this
                      Get.snackbar('Copied', 'User ID copied to clipboard');
                    }
                  },
                  title: 'User ID',
                  value: user.id.isNotEmpty ? user.id : 'Not available',
                  icon: Iconsax.copy,
                ),

                ProfileMenu(
                  onTap: () {
                    // TODO: Navigate to email update screen
                    Get.snackbar('Coming Soon', 'Email update feature will be added soon');
                  },
                  title: 'E-mail',
                  value: user.email.isNotEmpty ? user.email : 'Not available',
                ),

                ProfileMenu(
                  onTap: () {
                    _showUpdatePhoneDialog(context);
                  },
                  title: 'Phone Number',
                  value: user.phoneNumber.isNotEmpty
                      ? user.formattedPhoneNo
                      : 'Not set',
                ),

                ProfileMenu(
                  onTap: () {
                    _showUpdateNameDialog(context);
                  },
                  title: 'Full Name',
                  value: user.fullName.isNotEmpty ? user.fullName : 'Not set',
                ),

                ProfileMenu(
                  onTap: () {
                    // TODO: Navigate to username update
                    Get.snackbar('Coming Soon', 'Username update feature will be added soon');
                  },
                  title: 'Username',
                  value: user.userName.isNotEmpty ? user.userName : 'Not set',
                ),

                // Additional Information Section
                SizedBox(height: USizes.spaceBtnSections),
                USectionHeading(title: 'Account Information', showActionButton: false),
                SizedBox(height: USizes.spaceBtnItems),

                ProfileMenu(
                  onTap: () {},
                  title: 'Role',
                  value: user.role.isNotEmpty ? user.role : 'Not set',
                ),

                ProfileMenu(
                  onTap: () {},
                  title: 'Member Since',
                  value: user.createdAt.isNotEmpty ? _formatDate(user.createdAt) : 'Not available',
                ),

                // Account Settings Section
                SizedBox(height: USizes.spaceBtnSections),
                USectionHeading(title: 'Account Settings', showActionButton: false),
                SizedBox(height: USizes.spaceBtnItems),

                ProfileMenu(
                  onTap: () {
                    _showChangePasswordDialog(context);
                  },
                  title: 'Change Password',
                  value: '',
                  icon: Iconsax.lock,
                ),

                ProfileMenu(
                  onTap: () {
                    controller.logout();
                  },
                  title: 'Logout',
                  value: '',
                  icon: Iconsax.logout,
                ),

                Divider(),
                SizedBox(height: USizes.spaceBtnItems),

                // Close Account Button
                Center(
                    child: TextButton(
                        onPressed: () {
                          _showDeleteAccountDialog(context);
                        },
                        child: Text(
                            'Close Account',
                            style: TextStyle(color: Colors.red)
                        )
                    )
                ),
              ],
            ),
          ),
        );
      }),
    );
  }

  String _formatDate(String dateString) {
    try {
      final date = DateTime.parse(dateString);
      return '${date.day}/${date.month}/${date.year}';
    } catch (e) {
      return dateString;
    }
  }

  void _showUpdateNameDialog(BuildContext context) {
    final firstNameController = TextEditingController();
    final lastNameController = TextEditingController();
    final controller = Get.find<ProfileController>();
    final user = controller.user.value;

    firstNameController.text = user.firstName;
    lastNameController.text = user.lastName;

    Get.defaultDialog(
      title: 'Update Name',
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            controller: firstNameController,
            decoration: InputDecoration(
              labelText: 'First Name',
              border: OutlineInputBorder(),
            ),
          ),
          SizedBox(height: USizes.spaceBtnInputFields),
          TextField(
            controller: lastNameController,
            decoration: InputDecoration(
              labelText: 'Last Name',
              border: OutlineInputBorder(),
            ),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Get.back(),
          child: Text('Cancel'),
        ),
        ElevatedButton(
          onPressed: () async {
            if (firstNameController.text.isEmpty || lastNameController.text.isEmpty) {
              Get.snackbar('Error', 'Please fill in both names');
              return;
            }

            final success = await controller.updateProfile(
              firstName: firstNameController.text,
              lastName: lastNameController.text,
            );

            if (success) {
              Get.back();
            }
          },
          child: Text('Update Name'),
        ),
      ],
    );
  }

  void _showUpdatePhoneDialog(BuildContext context) {
    final phoneController = TextEditingController();
    final controller = Get.find<ProfileController>();
    final user = controller.user.value;

    phoneController.text = user.phoneNumber;

    Get.defaultDialog(
      title: 'Update Phone Number',
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            controller: phoneController,
            keyboardType: TextInputType.phone,
            decoration: InputDecoration(
              labelText: 'Phone Number',
              border: OutlineInputBorder(),
              prefixText: '+',
            ),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Get.back(),
          child: Text('Cancel'),
        ),
        ElevatedButton(
          onPressed: () async {
            if (phoneController.text.isEmpty) {
              Get.snackbar('Error', 'Please enter a phone number');
              return;
            }

            final success = await controller.updateProfile(
              phoneNumber: phoneController.text,
            );

            if (success) {
              Get.back();
            }
          },
          child: Text('Update Phone'),
        ),
      ],
    );
  }

  void _showChangePasswordDialog(BuildContext context) {
    final currentPasswordController = TextEditingController();
    final newPasswordController = TextEditingController();
    final confirmPasswordController = TextEditingController();
    final controller = Get.find<ProfileController>();

    Get.defaultDialog(
      title: 'Change Password',
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            controller: currentPasswordController,
            obscureText: true,
            decoration: InputDecoration(
              labelText: 'Current Password',
              border: OutlineInputBorder(),
            ),
          ),
          SizedBox(height: USizes.spaceBtnInputFields),
          TextField(
            controller: newPasswordController,
            obscureText: true,
            decoration: InputDecoration(
              labelText: 'New Password',
              border: OutlineInputBorder(),
            ),
          ),
          SizedBox(height: USizes.spaceBtnInputFields),
          TextField(
            controller: confirmPasswordController,
            obscureText: true,
            decoration: InputDecoration(
              labelText: 'Confirm New Password',
              border: OutlineInputBorder(),
            ),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Get.back(),
          child: Text('Cancel'),
        ),
        ElevatedButton(
          onPressed: () async {
            if (newPasswordController.text != confirmPasswordController.text) {
              Get.snackbar('Error', 'Passwords do not match');
              return;
            }

            if (newPasswordController.text.length < 6) {
              Get.snackbar('Error', 'Password must be at least 6 characters');
              return;
            }

            final success = await controller.changePassword(
              currentPasswordController.text,
              newPasswordController.text,
            );

            if (success) {
              Get.back();
            }
          },
          child: Text('Change Password'),
        ),
      ],
    );
  }

  void _showDeleteAccountDialog(BuildContext context) {
    final controller = Get.find<ProfileController>();

    Get.defaultDialog(
      title: 'Delete Account',
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.warning, color: Colors.red, size: 50),
          SizedBox(height: USizes.spaceBtnItems),
          Text(
            'Are you sure you want to delete your account?',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 16),
          ),
          SizedBox(height: USizes.spaceBtnItems),
          Text(
            'This action cannot be undone. All your data will be permanently deleted.',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 14, color: Colors.grey),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Get.back(),
          child: Text('Cancel'),
        ),
        ElevatedButton(
          onPressed: () async {
            final success = await controller.deleteAccount();
            if (success) {
              Get.back();
            }
          },
          style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
          child: Text('Delete Account'),
        ),
      ],
    );
  }
}