import 'package:flutter/material.dart';
import 'package:usahmaaz/features/shop/screens/order/widget/u_order_list_items.dart';
import '../../../../../common/widget/appbar/u_app_bar.dart';

class OrderScreen extends StatelessWidget {
  const OrderScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:UAppBar(
        showBackArrow: true,
        title: Text('My Orders', style: Theme.of(context).textTheme.headlineSmall),
      ),
      body: Padding(padding: EdgeInsets.all(24),
      child: UOrderListItems(),
      ),
    );
  }
}
