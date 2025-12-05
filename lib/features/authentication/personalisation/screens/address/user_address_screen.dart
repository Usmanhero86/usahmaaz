import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../../common/widget/appbar/u_app_bar.dart';
import '../../../../../utils/constants/colors.dart';
import '../../../../../providers/address_provider.dart';
import '../../models/address_model.dart';
import 'add_new_address.dart';
import 'widget/u_single_address.dart';

class UserAddressScreen extends StatelessWidget {
  const UserAddressScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        backgroundColor: UColors.primaryColor,
        onPressed: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const AddNewAddress()),
        ),
        child: const Icon(Icons.add, color: UColors.white),
      ),
      appBar: UAppBar(
        showBackArrow: true,
        title: Text(
          'Addresses',
          style: Theme.of(context).textTheme.headlineSmall,
        ),
      ),
      body: Consumer<AddressProvider>(
        builder: (context, addressController, child) {
          if (addressController.addresses.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(
                    Icons.location_on_outlined,
                    size: 64,
                    color: Colors.grey,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'No addresses yet',
                    style: Theme.of(context).textTheme.headlineSmall,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Add your first address to get started',
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ],
              ),
            );
          }

          return Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              children: [
                // Selected Address Section
                if (addressController.selectedAddress != null) ...[
                  Text(
                    'Selected Address',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 16),
                  USingleAddress(
                    address: addressController.selectedAddress!,
                    onTap: () {
                      _showAddressSelection(context);
                    },
                    showSelectButton: false,
                    showDeleteButton: true,
                    onDelete: () {
                      _showDeleteConfirmation(
                        context,
                        addressController.selectedAddress!,
                      );
                    },
                  ),
                  const SizedBox(height: 24),
                ],

                // All Addresses Section
                Text(
                  'All Addresses',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 16),

                Expanded(
                  child: ListView.separated(
                    itemCount: addressController.addresses.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 16),
                    itemBuilder: (context, index) {
                      final address = addressController.addresses[index];
                      final isSelected =
                          addressController.selectedAddress?.id == address.id;

                      // Don't show selected address twice
                      if (isSelected) return const SizedBox.shrink();

                      return USingleAddress(
                        address: address,
                        onTap: () {
                          addressController.selectAddress(address);
                        },
                        showSelectButton: true,
                        showDeleteButton: true,
                        onDelete: () {
                          _showDeleteConfirmation(context, address);
                        },
                      );
                    },
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  void _showDeleteConfirmation(BuildContext context, AddressModel address) {
    showDialog(
      context: context,
      builder: (BuildContext dialogContext) => AlertDialog(
        title: const Text("Delete Address"),
        content: const Text("Are you sure you want to delete this address?"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: Text(
              'Cancel',
              style: TextStyle(color: UColors.primaryColor),
            ),
          ),
          TextButton(
            onPressed: () {
              final addressController = Provider.of<AddressProvider>(
                context,
                listen: false,
              );
              addressController.deleteAddress(address.id);
              Navigator.pop(dialogContext);

              // Show success message
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Address deleted successfully'),
                  backgroundColor: Colors.green,
                ),
              );
            },
            child: const Text('Delete', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  void _showAddressSelection(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) => Container(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Select Address',
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
                IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(Icons.close),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Consumer<AddressProvider>(
              builder: (context, addressController, child) {
                return ListView.separated(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: addressController.addresses.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 12),
                  itemBuilder: (context, index) {
                    final address = addressController.addresses[index];
                    return USingleAddress(
                      address: address,
                      onTap: () {
                        addressController.selectAddress(address);
                        Navigator.pop(context);
                      },
                      showSelectButton: false,
                      showDeleteButton: false,
                    );
                  },
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
