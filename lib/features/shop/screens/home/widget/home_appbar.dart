import 'package:flutter/material.dart';
import 'package:get_storage/get_storage.dart';
import '../../../../../../common/widget/appbar/u_app_bar.dart';
import '../../../../../../common/widget/product_cart/cart_menu_icon.dart';
import '../../../../../../utils/constants/colors.dart';
import '../../../../../../utils/constants/text_strings.dart';

class UHomeAppBar extends StatelessWidget {
  const UHomeAppBar({
    super.key,
  });

  String _getUserName() {
    final storage = GetStorage();

    // Priority 1: Get full name directly
    final String? fullName = storage.read('fullName');
    if (fullName != null && fullName.isNotEmpty) {
      return fullName;
    }

    // Priority 2: Construct from first and last name
    final String? firstName = storage.read('firstName');
    final String? lastName = storage.read('lastName');

    if (firstName != null && firstName.isNotEmpty) {
      if (lastName != null && lastName.isNotEmpty) {
        return '$firstName $lastName';
      }
      return firstName;
    }

    // Priority 3: Get from user data map
    final userData = storage.read('user');
    if (userData != null) {
      try {
        final String? userFullName = userData['fullName'];
        if (userFullName != null && userFullName.isNotEmpty) {
          return userFullName;
        }

        final String? userFirstName = userData['firstName'];
        final String? userLastName = userData['lastName'];

        if (userFirstName != null && userFirstName.isNotEmpty) {
          if (userLastName != null && userLastName.isNotEmpty) {
            return '$userFirstName $userLastName';
          }
          return userFirstName;
        }
      } catch (e) {
        print('Error parsing user data: $e');
      }
    }

    // Priority 4: Use email username
    final String? email = storage.read('userEmail');
    if (email != null) {
      final emailUsername = email.split('@').first;
      return _capitalize(emailUsername);
    }

    // Default fallback
    return 'Guest';
  }

  String _capitalize(String text) {
    if (text.isEmpty) return text;
    return text[0].toUpperCase() + text.substring(1);
  }

  @override
  Widget build(BuildContext context) {
    final String userName = _getUserName();

    return UAppBar(
      showBackArrow: false,
      title: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            UText.homeAppbarTitle,
            style: Theme.of(context).textTheme.labelMedium?.apply(
                color: UColors.grey),
          ),
          Text(
            userName,
            style: Theme.of(context).textTheme.headlineSmall?.apply(
                color: UColors.white),
          ),
        ],
      ),
      actions: [
        UCartCounterIcon(
          onPressed: () {},
          iconColor: UColors.white,
        ),
      ],
    );
  }
}