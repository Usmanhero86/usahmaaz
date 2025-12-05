import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:iconsax/iconsax.dart';
import '../../../../../../common/widget/custom_shapes/containers/u_rounded_container.dart';
import '../../../../../../utils/constants/colors.dart';
import '../../../../../../utils/helpers/helper_functions.dart';
import '../../../../../../providers/address_provider.dart';
import '../../../models/address_model.dart';

class USingleAddress extends StatelessWidget {
  const USingleAddress({
    super.key,
    required this.address,
    required this.onTap,
    this.showSelectButton = false,
    this.showDeleteButton = false,
    this.onDelete,
  });

  final AddressModel address;
  final VoidCallback onTap;
  final bool showSelectButton;
  final bool showDeleteButton;
  final VoidCallback? onDelete;

  @override
  Widget build(BuildContext context) {
    final dark = UHelperFunctions.isDarkMode(context);

    return Consumer<AddressProvider>(
      builder: (context, addressController, child) {
        final isSelected = addressController.selectedAddress?.id == address.id;

        return URoundedContainer(
          padding: const EdgeInsets.all(16),
          width: double.infinity,
          showBorder: true,
          backgroundColor: isSelected
              ? UColors.primaryColor.withValues(alpha: 0.1)
              : Colors.transparent,
          borderColor: isSelected
              ? UColors.primaryColor
              : dark
              ? UColors.darkerGrey
              : UColors.grey,
          margin: const EdgeInsets.only(bottom: 16),
          child: Stack(
            children: [
              // Selection Indicator
              if (isSelected)
                const Positioned(
                  right: 5,
                  top: 0,
                  child: Icon(
                    Iconsax.tick_circle5,
                    color: UColors.primaryColor,
                  ),
                ),

              // Delete Button
              if (showDeleteButton)
                Positioned(
                  right: 5,
                  top: 0,
                  child: IconButton(
                    icon: const Icon(
                      Iconsax.trash,
                      size: 18,
                      color: Colors.red,
                    ),
                    onPressed: onDelete,
                  ),
                ),

              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Name
                  Text(
                    address.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 4),

                  // Phone Number
                  Text(
                    address.phoneNumber,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  const SizedBox(height: 4),

                  // Full Address
                  Text(
                    address.fullAddress,
                    softWrap: true,
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  const SizedBox(height: 8),

                  // Action Buttons
                  if (showSelectButton)
                    Row(
                      children: [
                        // Set as Default Button
                        if (!address.isDefault)
                          Expanded(
                            child: OutlinedButton(
                              onPressed: () {
                                addressController.setDefaultAddress(address.id);
                              },
                              child: const Text('Set as Default'),
                            ),
                          ),

                        if (!address.isDefault) const SizedBox(width: 8),

                        // Select Button
                        Expanded(
                          child: ElevatedButton(
                            onPressed: () {
                              addressController.selectAddress(address);
                              Navigator.pop(
                                context,
                              ); // Close if in bottom sheet
                            },
                            child: Text(isSelected ? 'Selected' : 'Select'),
                          ),
                        ),
                      ],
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
