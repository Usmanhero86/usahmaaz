import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:usahmaaz/features/shop/screens/order/widget/u_order_list_items.dart';
import '../../../../../common/widget/appbar/u_app_bar.dart';
import '../../../../../providers/order_provider.dart';

class OrderScreen extends StatelessWidget {
  const OrderScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: UAppBar(
        showBackArrow: true,
        title: Text(
          'My Orders',
          style: Theme.of(context).textTheme.headlineSmall,
        ),
        actions: [
          Consumer<OrderProvider>(
            builder: (context, orderController, child) => IconButton(
              icon: const Icon(Icons.refresh),
              onPressed: () => orderController.refreshOrders(),
            ),
          ),
        ],
      ),
      body: Consumer<OrderProvider>(
        builder: (context, orderController, child) => RefreshIndicator(
          onRefresh: () => orderController.refreshOrders(),
          child: const Padding(
            padding: EdgeInsets.all(24),
            child: UOrderListItems(),
          ),
        ),
      ),
    );
  }
}
