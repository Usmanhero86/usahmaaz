import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:iconsax/iconsax.dart';
import '../../../features/authentication/personalisation/screens/profile/profile_screen.dart';
import '../../../providers/profile_provider.dart';
import '../../../utils/constants/image_strings.dart';
import '../image/u_circular_image.dart';

class UUserprofileTile extends StatelessWidget {
  const UUserprofileTile({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<ProfileProvider>(
      builder: (context, profileController, child) {
        final user = profileController.user;

        return ListTile(
          leading: UCircularImage(
            fit: BoxFit.cover,
            image: user.profilePicture.isNotEmpty
                ? user.profilePicture
                : UImages.s1,
            width: 50,
            height: 50,
            padding: 0,
            isNetworkImage: user.profilePicture.isNotEmpty,
          ),
          // Name - Use actual user data
          title: Text(
            user.fullName.isNotEmpty ? user.fullName : 'Guest User',
            style: Theme.of(
              context,
            ).textTheme.headlineMedium!.apply(color: Colors.white),
          ),
          // Email - Use actual user data
          subtitle: Text(
            user.email.isNotEmpty ? user.email : 'Not logged in',
            style: Theme.of(
              context,
            ).textTheme.bodyMedium!.apply(color: Colors.white),
          ),
          trailing: IconButton(
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const ProfileScreen()),
            ),
            icon: const Icon(Iconsax.edit, color: Colors.white),
          ),
        );
      },
    );
  }
}
