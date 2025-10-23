import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import '../../../../../../common/widget/custom_shapes/containers/u_rounded_container.dart';
import '../../../../../../utils/constants/colors.dart';
import '../../../../../../utils/helpers/helper_functions.dart';

class UOrderListItems extends StatelessWidget {
  const UOrderListItems({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = UHelperFunctions.isDarkMode(context);
    return ListView.separated(
      separatorBuilder: (_, _) => SizedBox(height: 16.0),
      shrinkWrap: true,
      itemCount: 5,
      itemBuilder: (_, index) {
        return URoundedContainer(
          padding: EdgeInsets.all(16),
          showBorder: true,
          backgroundColor: dark ? UColors.dark : UColors.light,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                children: [
                  /// -1 Icon
                  Icon(Iconsax.ship),
                  SizedBox(width: 8),

                  /// --2 Status & Date
                  Expanded(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                            'Processing',
                            style: Theme.of(context).textTheme.bodyLarge!.apply(
                                color: UColors.primaryColor, fontWeightDelta: 1)),
                        Text(
                            '01 August, 2025',
                            style: Theme.of(context).textTheme.headlineSmall),
                      ],
                    ),
                  ),
                  /// --3 Icon
                  IconButton(
                    onPressed: () {},
                    icon: Icon(Iconsax.arrow_right_34, size: 16),),
                  SizedBox(width: 8),

                ],
              ),
              SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: Row(
                      children: [
                        /// -1 Icon
                        Icon(Iconsax.tag),
                        SizedBox(width: 8),

                        /// --2 Status & Date
                        Expanded(
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Order', style: Theme.of(context).textTheme.bodyMedium),
                              Text('#345g9', style: Theme.of(context).textTheme.headlineMedium),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                    child: Row(
                      children: [
                        /// -1 Icon
                        Icon(Iconsax.calendar),
                        SizedBox(width: 8),

                        /// --2 Status & Date
                        Expanded(
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Shipping Date', style: Theme.of(context).textTheme.bodyMedium),
                              Text('01 Aug, 2025', style: Theme.of(context).textTheme.headlineMedium),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },

    );
  }
}
