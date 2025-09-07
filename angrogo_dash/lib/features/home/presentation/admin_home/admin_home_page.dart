import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:angrogo_dash/core/theme/app_pallete.dart';
import 'package:angrogo_dash/core/controllers/user_controller.dart';
import 'package:angrogo_dash/core/widgets/smart_refresh_wrapper.dart';
import 'package:angrogo_dash/features/home/presentation/admin_home/controllers/admin_home_controller.dart';
import 'package:intl/intl.dart';

class AdminHomePage extends StatefulWidget {
  const AdminHomePage({super.key});

  @override
  State<AdminHomePage> createState() => _AdminHomePageState();
}

class _AdminHomePageState extends State<AdminHomePage> {
  final UserController userController = Get.find<UserController>();
  late final AdminHomeController adminController;

  @override
  void initState() {
    super.initState();
    adminController = Get.put(AdminHomeController());
  }

  /// Handle refresh action
  Future<void> _handleRefresh() async {
    try {
      // Refresh admin data
      adminController.refreshAdminData();

      // Simulate some async work
      await Future.delayed(const Duration(milliseconds: 800));

      // No need to show success message - the refresh indicator already shows completion
    } catch (e) {
      // Show error message only if refresh fails
      Get.snackbar(
        'Refresh Failed',
        'Failed to refresh admin data',
        backgroundColor: AppPallete.errorColor,
        colorText: AppPallete.whiteColor,
        duration: const Duration(seconds: 3),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: RefreshIndicatorAppBar(
        title: 'Admin Dashboard',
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
                      'Welcome back, Administrator!',
                      style: TextStyle(
                        color: AppPallete.whiteColor,
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Manage your system and users efficiently',
                      style: TextStyle(
                        color: AppPallete.whiteColor.withValues(alpha: 0.9),
                        fontSize: 16,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 10),

              // Admin-specific actions
              Text(
                'Admin Actions',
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
                    icon: Icons.people,
                    title: 'User Management',
                    subtitle: 'Manage all users',
                    color: AppPallete.primaryColor,
                    onTap: () {
                      Get.snackbar(
                        'User Management',
                        'User management feature coming soon',
                        backgroundColor: AppPallete.infoColor,
                        colorText: AppPallete.whiteColor,
                      );
                    },
                  ),
                  _buildActionCard(
                    icon: Icons.analytics,
                    title: 'Analytics',
                    subtitle: 'System analytics',
                    color: AppPallete.secondaryColor,
                    onTap: () {
                      Get.snackbar(
                        'Analytics',
                        'Analytics feature coming soon',
                        backgroundColor: AppPallete.infoColor,
                        colorText: AppPallete.whiteColor,
                      );
                    },
                  ),
                  _buildActionCard(
                    icon: Icons.settings,
                    title: 'System Settings',
                    subtitle: 'Configure system',
                    color: AppPallete.successColor,
                    onTap: () {
                      Get.snackbar(
                        'System Settings',
                        'System settings feature coming soon',
                        backgroundColor: AppPallete.infoColor,
                        colorText: AppPallete.whiteColor,
                      );
                    },
                  ),
                  _buildActionCard(
                    icon: Icons.security,
                    title: 'Security',
                    subtitle: 'Security settings',
                    color: AppPallete.warningColor,
                    onTap: () {
                      Get.snackbar(
                        'Security',
                        'Security feature coming soon',
                        backgroundColor: AppPallete.infoColor,
                        colorText: AppPallete.whiteColor,
                      );
                    },
                  ),
                ],
              ),

              const SizedBox(height: 24),

              // Admin-specific content
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: AppPallete.cardBackground.withValues(alpha: 0.7),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: AppPallete.borderColor.withValues(alpha: 0.3),
                    width: 1,
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Admin Dashboard',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: AppPallete.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'As an administrator, you have full access to system management tools, user oversight, and security controls. Use the action cards above to navigate to different administrative functions.',
                      style: TextStyle(
                        fontSize: 14,
                        color: AppPallete.textSecondary,
                        height: 1.5,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildActionCard({
    required IconData icon,
    required String title,
    required String subtitle,
    required Color color,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppPallete.cardBackground.withValues(alpha: 0.7),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: AppPallete.borderColor.withValues(alpha: 0.2),
            width: 1,
          ),
          boxShadow: [
            BoxShadow(
              color: AppPallete.shadowColor.withValues(alpha: 0.1),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(icon, color: color, size: 32),
            ),
            const SizedBox(height: 12),
            Text(
              title,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: AppPallete.textPrimary,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 4),
            Text(
              subtitle,
              style: TextStyle(fontSize: 12, color: AppPallete.textSecondary),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  String _formatDateTime(DateTime? dateTime) {
    if (dateTime == null) return 'Unknown';
    return DateFormat('MMM dd, yyyy HH:mm').format(dateTime);
  }
}
