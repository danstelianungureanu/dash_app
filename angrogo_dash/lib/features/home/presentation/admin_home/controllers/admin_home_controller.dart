import 'package:get/get.dart';
import 'package:angrogo_dash/core/controllers/user_controller.dart';

class AdminHomeController extends GetxController {
  final UserController userController = Get.find<UserController>();

  // Admin-specific reactive variables
  final RxInt totalUsers = 0.obs;
  final RxInt activeProjects = 0.obs;
  final RxInt pendingRequests = 0.obs;
  final RxDouble systemHealth = 100.0.obs;

  @override
  void onInit() {
    super.onInit();
    _loadAdminData();
  }

  /// Load admin-specific data
  void _loadAdminData() {
    // Simulate loading admin data
    totalUsers.value = 156;
    activeProjects.value = 23;
    pendingRequests.value = 8;
    systemHealth.value = 98.5;
  }

  /// Refresh admin data
  void refreshAdminData() {
    _loadAdminData();
    Get.snackbar(
      'Admin Data Refreshed',
      'All admin data has been updated',
      backgroundColor: Get.theme.colorScheme.primary,
      colorText: Get.theme.colorScheme.onPrimary,
    );
  }

  /// Get quick actions for admin
  List<Map<String, dynamic>> getQuickActions() {
    return [
      {
        'icon': '👥',
        'title': 'User Management',
        'subtitle': 'Manage all users',
        'action': () => _navigateToUserManagement(),
      },
      {
        'icon': '📊',
        'title': 'Analytics',
        'subtitle': 'System analytics',
        'action': () => _navigateToAnalytics(),
      },
      {
        'icon': '⚙️',
        'title': 'System Settings',
        'subtitle': 'Configure system',
        'action': () => _navigateToSystemSettings(),
      },
      {
        'icon': '🔒',
        'title': 'Security',
        'subtitle': 'Security settings',
        'action': () => _navigateToSecurity(),
      },
    ];
  }

  /// Navigate to user management
  void _navigateToUserManagement() {
    Get.snackbar(
      'User Management',
      'User management feature coming soon',
      backgroundColor: Get.theme.colorScheme.primary,
      colorText: Get.theme.colorScheme.onPrimary,
    );
  }

  /// Navigate to analytics
  void _navigateToAnalytics() {
    Get.snackbar(
      'Analytics',
      'Analytics feature coming soon',
      backgroundColor: Get.theme.colorScheme.primary,
      colorText: Get.theme.colorScheme.onPrimary,
    );
  }

  /// Navigate to system settings
  void _navigateToSystemSettings() {
    Get.snackbar(
      'System Settings',
      'System settings feature coming soon',
      backgroundColor: Get.theme.colorScheme.primary,
      colorText: Get.theme.colorScheme.onPrimary,
    );
  }

  /// Navigate to security
  void _navigateToSecurity() {
    Get.snackbar(
      'Security',
      'Security feature coming soon',
      backgroundColor: Get.theme.colorScheme.primary,
      colorText: Get.theme.colorScheme.onPrimary,
    );
  }

  /// Get system statistics
  Map<String, dynamic> getSystemStats() {
    return {
      'totalUsers': totalUsers.value,
      'activeProjects': activeProjects.value,
      'pendingRequests': pendingRequests.value,
      'systemHealth': systemHealth.value,
    };
  }
}
