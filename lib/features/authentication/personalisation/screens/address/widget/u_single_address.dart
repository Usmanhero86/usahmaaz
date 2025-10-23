import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import '../../../../../../common/widget/custom_shapes/containers/u_rounded_container.dart';
import '../../../../../../utils/constants/colors.dart';
import '../../../../../../utils/helpers/helper_functions.dart';

class USingleAddress extends StatelessWidget {
  const USingleAddress({
    super.key, required this.selectedAddress
  });
  final bool selectedAddress;

  @override
  Widget build(BuildContext context) {
    final dark = UHelperFunctions.isDarkMode(context);
    return URoundedContainer(
      padding: EdgeInsets.all(16),
      width: double.infinity,
      showBorder: true,
      backgroundColor: selectedAddress
          ? UColors.primaryColor.withOpacity(0.5)
      : Colors.transparent,
      borderColor:selectedAddress
          ? Colors.transparent
          : dark
          ? UColors.darkerGrey
          : UColors.grey,
      margin: EdgeInsets.only(bottom: 16),
      child: Stack(
        children: [
          Positioned(
            right: 5,
            top: 0,
            child: Icon(
              selectedAddress ? Iconsax.tick_circle5 : null,
            color: selectedAddress
                ? Colors.lightGreenAccent
                : dark
                ? UColors.light
                : UColors.dark.withOpacity(0.6),),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Usman Mohammed',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.titleLarge,
              ),
              SizedBox(height: 4),
              Text('(+234) 804 5371 929',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                // style: Theme.of(context).textTheme.titleLarge,
              ),
              SizedBox(height: 4),
              Text('78596 State Library, Central Kano, Kano, 5463, Nigeria',
                softWrap: true,
              ),

            ],
          )
        ],
      ),
    );
  }
}
