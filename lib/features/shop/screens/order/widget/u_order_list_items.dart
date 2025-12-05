import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:iconsax/iconsax.dart';
import 'package:usahmaaz/features/shop/models/order_model.dart';
import '../../../../../../common/widget/custom_shapes/containers/u_rounded_container.dart';
import '../../../../../../utils/constants/colors.dart';
import '../../../../../../utils/helpers/helper_functions.dart';
import '../../../../../../providers/order_provider.dart';

class UOrderListItems extends StatelessWidget {
  const UOrderListItems({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<OrderProvider>(
      builder: (context, orderController, child) {
        if (orderController.isLoading) {
          return const Center(child: CircularProgressIndicator());
        }

        if (orderController.orders.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(
                  Icons.shopping_bag_outlined,
                  size: 64,
                  color: Colors.grey,
                ),
                const SizedBox(height: 16),
                Text(
                  'No orders yet',
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
                const SizedBox(height: 8),
                Text(
                  'Your orders will appear here',
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: () => orderController.refreshOrders(),
                  child: const Text('Refresh'),
                ),
              ],
            ),
          );
        }

        if (orderController.errorMessage.isNotEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.error_outline, size: 64, color: Colors.red),
                const SizedBox(height: 16),
                Text(
                  'Error loading orders',
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
                const SizedBox(height: 8),
                Text(
                  orderController.errorMessage,
                  style: Theme.of(context).textTheme.bodyMedium,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: () => orderController.refreshOrders(),
                  child: const Text('Try Again'),
                ),
              ],
            ),
          );
        }

        return ListView.separated(
          separatorBuilder: (_, __) => const SizedBox(height: 16.0),
          shrinkWrap: true,
          itemCount: orderController.orders.length,
          itemBuilder: (_, index) {
            final order = orderController.orders[index];
            return _buildOrderItem(context, order);
          },
        );
      },
    );
  }

  Widget _buildOrderItem(BuildContext context, OrderModel order) {
    final dark = UHelperFunctions.isDarkMode(context);

    return URoundedContainer(
      padding: const EdgeInsets.all(16),
      showBorder: true,
      backgroundColor: dark ? UColors.dark : UColors.light,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Header Row
          Row(
            children: [
              // Status Icon
              Icon(
                _getStatusIcon(order.shippingStatus),
                color: order.statusColor,
              ),
              const SizedBox(width: 8),

              // Status & Date
              Expanded(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      order.statusDisplayText,
                      style: Theme.of(context).textTheme.bodyLarge!.apply(
                        color: order.statusColor,
                        fontWeightDelta: 1,
                      ),
                    ),
                    Text(
                      order.formattedDate,
                      style: Theme.of(context).textTheme.headlineSmall,
                    ),
                  ],
                ),
              ),

              // View Details Icon
              IconButton(
                onPressed: () {
                  _showOrderDetails(context, order);
                },
                icon: const Icon(Iconsax.arrow_right_34, size: 16),
              ),
            ],
          ),

          const SizedBox(height: 16),

          // Details Row
          Row(
            children: [
              // Order Number
              Expanded(
                child: Row(
                  children: [
                    const Icon(Iconsax.tag, size: 16),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Order',
                            style: Theme.of(context).textTheme.labelMedium,
                          ),
                          Text(
                            order.orderNumber,
                            style: Theme.of(
                              context,
                            ).textTheme.bodyMedium!.apply(fontWeightDelta: 1),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              // Total Amount
              Expanded(
                child: Row(
                  children: [
                    const Icon(Iconsax.dollar_circle, size: 16),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Total',
                            style: Theme.of(context).textTheme.labelMedium,
                          ),
                          Text(
                            '\${order.totalAmount.toStringAsFixed(2)}',
                            style: Theme.of(
                              context,
                            ).textTheme.bodyMedium!.apply(fontWeightDelta: 1),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          // Items Summary
          if (order.items.isNotEmpty) ...[
            const SizedBox(height: 12),
            const Divider(),
            const SizedBox(height: 8),
            Row(
              children: [
                const Icon(Iconsax.box, size: 14),
                const SizedBox(width: 8),
                Text(
                  '${order.items.length} item${order.items.length > 1 ? 's' : ''}',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Text(
                    order.items.map((item) => item.productName).join(', '),
                    style: Theme.of(context).textTheme.bodySmall,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }

  IconData _getStatusIcon(String status) {
    switch (status.toLowerCase()) {
      case 'pending':
        return Iconsax.clock;
      case 'shipped':
        return Iconsax.truck;
      case 'delivered':
        return Iconsax.tick_circle;
      case 'cancelled':
        return Iconsax.close_circle;
      default:
        return Iconsax.box;
    }
  }

  void _showOrderDetails(BuildContext context, OrderModel order) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) => Container(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Order Details',
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
                IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(Icons.close),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Text(
              'Order #${order.orderNumber}',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            Text(
              'Status: ${order.statusDisplayText}',
              style: Theme.of(
                context,
              ).textTheme.bodyMedium!.apply(color: order.statusColor),
            ),
            const SizedBox(height: 8),
            Text('Placed on: ${order.formattedDate}'),
            const SizedBox(height: 16),
            Text('Items:', style: Theme.of(context).textTheme.titleSmall),
            ...order.items.map(
              (item) => Padding(
                padding: const EdgeInsets.symmetric(vertical: 4),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(item.productName),
                    Text('\${item.totalCost.toStringAsFixed(2)}'),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            const Divider(),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Total:', style: Theme.of(context).textTheme.titleMedium),
                Text(
                  '\${order.totalAmount.toStringAsFixed(2)}',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
