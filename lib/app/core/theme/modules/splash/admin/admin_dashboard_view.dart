import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'admin_controller.dart';
import '../../../../../../app/core/theme/app_theme.dart';
import '../../../../../../app/core/theme/routes/app_pages.dart';


class AdminDashboardView extends GetView<AdminController> {
  const AdminDashboardView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Admin Dashboard'),
        actions: [
          PopupMenuButton(
            icon: const Icon(Icons.more_vert),
            itemBuilder: (context) => [
              const PopupMenuItem(
                value: 'sample',
                child: Row(
                  children: [
                    Icon(Icons.add_shopping_cart, size: 20),
                    SizedBox(width: 8),
                    Text('Add Sample Products'),
                  ],
                ),
              ),
              const PopupMenuItem(
                value: 'logout',
                child: Row(
                  children: [
                    Icon(Icons.logout, size: 20),
                    SizedBox(width: 8),
                    Text('Logout'),
                  ],
                ),
              ),
            ],
            onSelected: (value) {
              if (value == 'sample') {
                controller.addSampleProducts();
              } else if (value == 'logout') {
                controller.logout();
              }
            },
          ),
        ],
      ),
      body: GridView.count(
        crossAxisCount: Get.width > 600 ? 3 : 2,
        padding: const EdgeInsets.all(20),
        crossAxisSpacing: 20,
        mainAxisSpacing: 30,
        children: [
          _buildDashboardCard(
            icon: Icons.inventory,
            title: 'Manage Products',
            subtitle: 'Add, Edit, Delete',
            color: AppTheme.primaryColor,
            onTap: () => Get.toNamed(Routes.ADMIN_PRODUCTS),
          ),
          _buildDashboardCard(
            icon: Icons.receipt_long,
            title: 'Manage Orders',
            subtitle: 'View & Update Status',
            color: AppTheme.secondaryColor,
            onTap: () => Get.toNamed(Routes.ADMIN_ORDERS),
          ),
          Obx(() => _buildStatCard(
            icon: Icons.shopping_bag,
            title: 'Total Products',
            value: '${controller.totalProducts.value}',
            color: Colors.blue,
          )),
          Obx(() => _buildStatCard(
            icon: Icons.shopping_cart,
            title: 'Total Orders',
            value: '${controller.totalOrders.value}',
            color: Colors.orange,
          )),
        ],
      ),
    );
  }

  Widget _buildDashboardCard({
    required IconData icon,
    required String title,
    required String subtitle,
    required Color color,
    required VoidCallback onTap,
  }) {
    return AspectRatio(
      aspectRatio: 1, // square card
      child: Card(
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(12),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: color.withOpacity(0.1),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(icon, size: 36, color: color),
                ),
                const SizedBox(height: 10),
                Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  subtitle,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 12),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildStatCard({
    required IconData icon,
    required String title,
    required String value,
    required Color color,
  }) {
    return AspectRatio(
      aspectRatio: 1,
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 36, color: color),
              const SizedBox(height: 10),
              Text(
                value,
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: color,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }

}
