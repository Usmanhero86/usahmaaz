import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:iconsax/iconsax.dart';
import 'package:usahmaaz/features/authentication/personalisation/screens/profile/widget/profile_menu.dart';
import '../../../../../common/widget/appbar/u_app_bar.dart';
import '../../../../../common/widget/image/u_circular_image.dart';
import '../../../../../common/widget/texts/section_heading.dart';
import '../../../../../utils/constants/image_strings.dart';
import '../../../../../utils/constants/sizes.dart';
import '../../../../../providers/profile_provider.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: UAppBar(
        showBackArrow: true,
        title: Text(
          'Profile',
          style: Theme.of(context).textTheme.headlineMedium,
        ),
      ),
      body: Consumer<ProfileProvider>(
        builder: (context, controller, child) {
          if (controller.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          final user = controller.user;

          return SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(USizes.defaultSpace),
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
                        const SizedBox(height: USizes.spaceBtnItems),
                        TextButton(
                          onPressed: () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text(
                                  'Profile picture change feature coming soon',
                                ),
                              ),
                            );
                          },
                          child: const Text('Change Profile Picture'),
                        ),
                      ],
                    ),
                  ),

                  // --Details
                  const SizedBox(height: USizes.spaceBtnItems / 2),
                  const Divider(),
                  const SizedBox(height: USizes.spaceBtnItems),

                  const USectionHeading(
                    title: 'Profile Information',
                    showActionButton: false,
                  ),
                  const SizedBox(height: USizes.spaceBtnItems),

                  // User Information
                  ProfileMenu(
                    onTap: () {
                      if (user.id.isNotEmpty) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('User ID copied to clipboard'),
                          ),
                        );
                      }
                    },
                    title: 'User ID',
                    value: user.id.isNotEmpty ? user.id : 'Not available',
                    icon: Iconsax.copy,
                  ),

                  ProfileMenu(
                    onTap: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Email update feature coming soon'),
                        ),
                      );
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
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Username update feature coming soon'),
                        ),
                      );
                    },
                    title: 'Username',
                    value: user.userName.isNotEmpty ? user.userName : 'Not set',
                  ),

                  // Additional Information Section
                  const SizedBox(height: USizes.spaceBtnSections),
                  const USectionHeading(
                    title: 'Account Information',
                    showActionButton: false,
                  ),
                  const SizedBox(height: USizes.spaceBtnItems),

                  ProfileMenu(
                    onTap: () {},
                    title: 'Role',
                    value: user.role.isNotEmpty ? user.role : 'Not set',
                  ),

                  ProfileMenu(
                    onTap: () {},
                    title: 'Member Since',
                    value: user.createdAt.isNotEmpty
                        ? _formatDate(user.createdAt)
                        : 'Not available',
                  ),

                  // Account Settings Section
                  const SizedBox(height: USizes.spaceBtnSections),
                  const USectionHeading(
                    title: 'Account Settings',
                    showActionButton: false,
                  ),
                  const SizedBox(height: USizes.spaceBtnItems),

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

                  const Divider(),
                  const SizedBox(height: USizes.spaceBtnItems),

                  // Close Account Button
                  Center(
                    child: TextButton(
                      onPressed: () {
                        _showDeleteAccountDialog(context);
                      },
                      child: const Text(
                        'Close Account',
                        style: TextStyle(color: Colors.red),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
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
    final controller = Provider.of<ProfileProvider>(context, listen: false);
    final user = controller.user;

    firstNameController.text = user.firstName;
    lastNameController.text = user.lastName;

    showDialog(
      context: context,
      builder: (BuildContext dialogContext) => AlertDialog(
        title: const Text('Update Name'),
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
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () async {
              if (firstNameController.text.isEmpty ||
                  lastNameController.text.isEmpty) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Please fill in both names')),
                );
                return;
              }

              final success = await controller.updateProfile(
                firstName: firstNameController.text,
                lastName: lastNameController.text,
              );

              if (success && dialogContext.mounted) {
                Navigator.pop(dialogContext);
              }
            },
            child: const Text('Update Name'),
          ),
        ],
      ),
    );
  }

  void _showUpdatePhoneDialog(BuildContext context) {
    final phoneController = TextEditingController();
    final controller = Provider.of<ProfileProvider>(context, listen: false);
    final user = controller.user;

    phoneController.text = user.phoneNumber;

    showDialog(
      context: context,
      builder: (BuildContext dialogContext) => AlertDialog(
        title: const Text('Update Phone Number'),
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
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () async {
              if (phoneController.text.isEmpty) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Please enter a phone number')),
                );
                return;
              }

              final success = await controller.updateProfile(
                phoneNumber: phoneController.text,
              );

              if (success && dialogContext.mounted) {
                Navigator.pop(dialogContext);
              }
            },
            child: const Text('Update Phone'),
          ),
        ],
      ),
    );
  }

  void _showChangePasswordDialog(BuildContext context) {
    final currentPasswordController = TextEditingController();
    final newPasswordController = TextEditingController();
    final confirmPasswordController = TextEditingController();
    final controller = Provider.of<ProfileProvider>(context, listen: false);

    showDialog(
      context: context,
      builder: (BuildContext dialogContext) => AlertDialog(
        title: const Text('Change Password'),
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
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () async {
              if (newPasswordController.text !=
                  confirmPasswordController.text) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Passwords do not match')),
                );
                return;
              }

              if (newPasswordController.text.length < 6) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Password must be at least 6 characters'),
                  ),
                );
                return;
              }

              final success = await controller.changePassword(
                currentPasswordController.text,
                newPasswordController.text,
              );

              if (success && dialogContext.mounted) {
                Navigator.pop(dialogContext);
              }
            },
            child: const Text('Change Password'),
          ),
        ],
      ),
    );
  }

  void _showDeleteAccountDialog(BuildContext context) {
    final controller = Provider.of<ProfileProvider>(context, listen: false);

    showDialog(
      context: context,
      builder: (BuildContext dialogContext) => AlertDialog(
        title: const Text('Delete Account'),
        content: const Column(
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
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () async {
              final success = await controller.deleteAccount();
              if (success && dialogContext.mounted) {
                Navigator.pop(dialogContext);
              }
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            child: const Text('Delete Account'),
          ),
        ],
      ),
    );
  }
}
