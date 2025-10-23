import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/admin_auth_controller.dart';

class AdminDashboardScreen extends StatelessWidget {
   AdminDashboardScreen({super.key});

  final AdminAuthController authController = Get.find<AdminAuthController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Admin Dashboard'),
        actions: [
          IconButton(
            icon: Icon(Icons.person),
            onPressed: () => Get.toNamed('/admin-profile'),
          ),
          IconButton(
            icon: Icon(Icons.logout),
            onPressed: () => authController.adminLogout(),
          ),
        ],
      ),
      body: GridView.count(
        crossAxisCount: 2,
        padding: EdgeInsets.all(16),
        children: [
          _buildDashboardItem(
            context,
            'Products',
            Icons.shopping_bag,
            Colors.blue,
                () => Get.toNamed('/product-management'),
          ),
          _buildDashboardItem(
            context,
            'Brands',
            Icons.branding_watermark,
            Colors.green,
                () => Get.toNamed('/brand-management'),
          ),
          _buildDashboardItem(
            context,
            'Orders',
            Icons.receipt,
            Colors.orange,
                () {},
          ),
          _buildDashboardItem(
            context,
            'Users',
            Icons.people,
            Colors.purple,
                () {},
          ),
        ],
      ),
    );
  }

  Widget _buildDashboardItem(
      BuildContext context,
      String title,
      IconData icon,
      Color color,
      VoidCallback onTap,
      ) {
    return Card(
      elevation: 2,
      child: InkWell(
        onTap: onTap,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 48, color: color),
            SizedBox(height: 8),
            Text(title, style: Theme.of(context).textTheme.headlineMedium),
          ],
        ),
      ),
    );
  }
}