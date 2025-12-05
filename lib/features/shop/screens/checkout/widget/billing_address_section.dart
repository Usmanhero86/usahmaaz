import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../../../common/widget/texts/section_heading.dart';
import '../../../../../../providers/address_provider.dart';
import '../../../../authentication/personalisation/screens/address/widget/address_bottom_sheet.dart';

class BillingAddressSection extends StatelessWidget {
  const BillingAddressSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<AddressProvider>(
      builder: (context, addressController, child) {
        final selectedAddress = addressController.selectedAddress;

        if (selectedAddress == null) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              USectionHeading(
                title: 'Shipping Address',
                buttonTitle: 'Add Address',
                onPressed: () => _showAddressSelection(context),
              ),
              Text(
                'No address selected',
                style: Theme.of(
                  context,
                ).textTheme.bodyLarge?.apply(color: Colors.grey),
              ),
              const SizedBox(height: 16),
            ],
          );
        }

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            USectionHeading(
              title: 'Shipping Address',
              buttonTitle: 'Change',
              onPressed: () => _showAddressSelection(context),
            ),
            Text(
              selectedAddress.country,
              style: Theme.of(context).textTheme.bodyLarge,
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                const Icon(Icons.phone, color: Colors.grey, size: 16),
                const SizedBox(width: 16),
                Text(
                  selectedAddress.phoneNumber,
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(
                  Icons.location_history,
                  color: Colors.grey,
                  size: 16,
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Text(
                    selectedAddress.fullAddress,
                    style: Theme.of(context).textTheme.bodyMedium,
                    softWrap: true,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
          ],
        );
      },
    );
  }

  void _showAddressSelection(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) => const AddressSelectionBottomSheet(),
    );
  }
}
