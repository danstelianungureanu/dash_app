import 'package:get/get.dart';
import 'package:angrogo_dash/core/controllers/user_controller.dart';

class UserHomeController extends GetxController {
  final UserController userController = Get.find<UserController>();

  // User-specific reactive variables
  final RxInt assignedTasks = 0.obs;
  final RxInt completedTasks = 0.obs;
  final RxInt projectFiles = 0.obs;
  final RxInt unreadMessages = 0.obs;

  @override
  void onInit() {
    super.onInit();
    _loadUserData();
  }

  /// Load user-specific data
  void _loadUserData() {
    // Simulate loading user data
    assignedTasks.value = 7;
    completedTasks.value = 23;
    projectFiles.value = 15;
    unreadMessages.value = 3;
  }

  /// Refresh user data
  void refreshUserData() {
    _loadUserData();
    Get.snackbar(
      'User Data Refreshed',
      'All user data has been updated',
      backgroundColor: Get.theme.colorScheme.primary,
      colorText: Get.theme.colorScheme.onPrimary,
    );
  }

  /// Get user actions
  List<Map<String, dynamic>> getUserActions() {
    return [
      {
        'icon': '📝',
        'title': 'My Tasks',
        'subtitle': 'View assigned tasks',
        'action': () => _navigateToMyTasks(),
      },
      {
        'icon': '📁',
        'title': 'My Projects',
        'subtitle': 'Access project files',
        'action': () => _navigateToMyProjects(),
      },
      {
        'icon': '📅',
        'title': 'Calendar',
        'subtitle': 'View schedule',
        'action': () => _navigateToCalendar(),
      },
      {
        'icon': '💬',
        'title': 'Messages',
        'subtitle': 'Team communication',
        'action': () => _navigateToMessages(),
      },
    ];
  }

  /// Navigate to my tasks
  void _navigateToMyTasks() {
    Get.snackbar(
      'My Tasks',
      'Task management feature coming soon',
      backgroundColor: Get.theme.colorScheme.primary,
      colorText: Get.theme.colorScheme.onPrimary,
    );
  }

  /// Navigate to my projects
  void _navigateToMyProjects() {
    Get.snackbar(
      'My Projects',
      'Project access feature coming soon',
      backgroundColor: Get.theme.colorScheme.primary,
      colorText: Get.theme.colorScheme.onPrimary,
    );
  }

  /// Navigate to calendar
  void _navigateToCalendar() {
    Get.snackbar(
      'Calendar',
      'Calendar feature coming soon',
      backgroundColor: Get.theme.colorScheme.primary,
      colorText: Get.theme.colorScheme.onPrimary,
    );
  }

  /// Navigate to messages
  void _navigateToMessages() {
    Get.snackbar(
      'Messages',
      'Messaging feature coming soon',
      backgroundColor: Get.theme.colorScheme.primary,
      colorText: Get.theme.colorScheme.onPrimary,
    );
  }

  /// Get user statistics
  Map<String, dynamic> getUserStats() {
    return {
      'assignedTasks': assignedTasks.value,
      'completedTasks': completedTasks.value,
      'projectFiles': projectFiles.value,
      'unreadMessages': unreadMessages.value,
    };
  }
}
