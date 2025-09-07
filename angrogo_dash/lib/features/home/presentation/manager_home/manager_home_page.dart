import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:angrogo_dash/core/theme/app_pallete.dart';
import 'package:angrogo_dash/core/controllers/user_controller.dart';
import 'package:angrogo_dash/core/widgets/smart_refresh_wrapper.dart';

class ManagerHomePage extends StatefulWidget {
  const ManagerHomePage({super.key});

  @override
  State<ManagerHomePage> createState() => _ManagerHomePageState();
}

class _ManagerHomePageState extends State<ManagerHomePage> {
  final UserController userController = Get.find<UserController>();

  /// Handle refresh action
  Future<void> _handleRefresh() async {
    try {
      // Simulate some async work
      await Future.delayed(const Duration(milliseconds: 800));

      // Show success message
      Get.snackbar(
        'Refresh Completed',
        'Manager dashboard refreshed successfully',
        backgroundColor: AppPallete.successColor,
        colorText: AppPallete.whiteColor,
        duration: const Duration(seconds: 2),
      );
    } catch (e) {
      // Show error message only if refresh fails
      Get.snackbar(
        'Refresh Failed',
        'Failed to refresh manager dashboard',
        backgroundColor: AppPallete.errorColor,
        colorText: AppPallete.whiteColor,
        duration: const Duration(seconds: 3),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Manager Dashboard'),
        backgroundColor: AppPallete.primaryColor,
        foregroundColor: AppPallete.whiteColor,
        actions: [
          // Session status indicator
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            margin: const EdgeInsets.only(right: 8),
            decoration: BoxDecoration(
              color: userController.isSessionValid
                  ? AppPallete.successColor
                  : AppPallete.errorColor,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              userController.isSessionValid ? 'Online' : 'Offline',
              style: TextStyle(
                color: AppPallete.whiteColor,
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          // Refresh session button
          IconButton(
            onPressed: () {
              userController.refreshSession();
              Get.snackbar(
                'Session Refreshed',
                'Session has been refreshed successfully',
                backgroundColor: AppPallete.successColor,
                colorText: AppPallete.whiteColor,
              );
            },
            icon: Icon(Icons.refresh, color: AppPallete.whiteColor),
            tooltip: 'Refresh Session',
          ),
          // User info and logout
          PopupMenuButton<String>(
            icon: Icon(Icons.account_circle, color: AppPallete.whiteColor),
            onSelected: (value) {
              if (value == 'logout') {
                userController.logout();
                Get.offAllNamed('/login');
              }
            },
            itemBuilder: (context) => [
              PopupMenuItem(
                value: 'profile',
                child: Row(
                  children: [
                    Icon(Icons.person, color: AppPallete.primaryColor),
                    const SizedBox(width: 8),
                    Text('Profile'),
                  ],
                ),
              ),
              PopupMenuItem(
                value: 'logout',
                child: Row(
                  children: [
                    Icon(Icons.logout, color: AppPallete.errorColor),
                    const SizedBox(width: 8),
                    Text('Logout'),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
      body: SmartRefreshWrapper(
        onRefresh: _handleRefresh,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Welcome section
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      AppPallete.primaryColor,
                      AppPallete.secondaryColor,
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Welcome back, Manager!',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: AppPallete.whiteColor,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Manage your business operations efficiently',
                      style: TextStyle(
                        fontSize: 16,
                        color: AppPallete.whiteColor.withValues(alpha: 0.9),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              // Quick Actions Grid
              Text(
                'Quick Actions',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: AppPallete.textPrimary,
                ),
              ),
              const SizedBox(height: 16),
              GridView.count(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisCount: 2,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                childAspectRatio: 1.2,
                children: [
                  _buildActionCard(
                    icon: Icons.inventory_2,
                    title: 'Stock Management',
                    subtitle: 'Manage categories and products',
                    color: AppPallete.primaryColor,
                    onTap: () => Get.toNamed('/stock'),
                  ),
                  _buildActionCard(
                    icon: Icons.analytics,
                    title: 'Analytics',
                    subtitle: 'View business insights',
                    color: AppPallete.secondaryColor,
                    onTap: () {
                      Get.snackbar(
                        'Coming Soon',
                        'Analytics feature will be available soon!',
                        backgroundColor: AppPallete.infoColor,
                        colorText: AppPallete.whiteColor,
                      );
                    },
                  ),
                  _buildActionCard(
                    icon: Icons.people,
                    title: 'Team Management',
                    subtitle: 'Manage team members',
                    color: AppPallete.successColor,
                    onTap: () {
                      Get.snackbar(
                        'Coming Soon',
                        'Team management feature will be available soon!',
                        backgroundColor: AppPallete.infoColor,
                        colorText: AppPallete.whiteColor,
                      );
                    },
                  ),
                  _buildActionCard(
                    icon: Icons.settings,
                    title: 'Settings',
                    subtitle: 'Configure preferences',
                    color: AppPallete.warningColor,
                    onTap: () {
                      Get.snackbar(
                        'Coming Soon',
                        'Settings feature will be available soon!',
                        backgroundColor: AppPallete.infoColor,
                        colorText: AppPallete.whiteColor,
                      );
                    },
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// Build a quick action card
  Widget _buildActionCard({
    required IconData icon,
    required String title,
    required String subtitle,
    required Color color,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: color.withValues(alpha: 0.3)),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 40, color: color),
            const SizedBox(height: 8),
            Text(
              title,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: color,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 4),
            Text(
              subtitle,
              style: TextStyle(
                fontSize: 12,
                color: color.withValues(alpha: 0.7),
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
