import 'package:get/get.dart';
import 'package:angrogo_dash/core/controllers/user_controller.dart';

class TesterHomeController extends GetxController {
  final UserController userController = Get.find<UserController>();

  // Tester-specific reactive variables
  final RxInt activeBugs = 0.obs;
  final RxInt resolvedBugs = 0.obs;
  final RxInt testCases = 0.obs;
  final RxInt testResults = 0.obs;

  @override
  void onInit() {
    super.onInit();
    _loadTesterData();
  }

  /// Load tester-specific data
  void _loadTesterData() {
    // Simulate loading tester data
    activeBugs.value = 15;
    resolvedBugs.value = 42;
    testCases.value = 89;
    testResults.value = 156;
  }

  /// Refresh tester data
  void refreshTesterData() {
    _loadTesterData();
    Get.snackbar(
      'Tester Data Refreshed',
      'All tester data has been updated',
      backgroundColor: Get.theme.colorScheme.primary,
      colorText: Get.theme.colorScheme.onPrimary,
    );
  }

  /// Get tester actions
  List<Map<String, dynamic>> getTesterActions() {
    return [
      {
        'icon': '🐛',
        'title': 'Bug Reports',
        'subtitle': 'Report and track bugs',
        'action': () => _navigateToBugReports(),
      },
      {
        'icon': '🧪',
        'title': 'Test Cases',
        'subtitle': 'Manage test scenarios',
        'action': () => _navigateToTestCases(),
      },
      {
        'icon': '📊',
        'title': 'Test Results',
        'subtitle': 'View test outcomes',
        'action': () => _navigateToTestResults(),
      },
      {
        'icon': '⚙️',
        'title': 'Test Settings',
        'subtitle': 'Configure testing tools',
        'action': () => _navigateToTestSettings(),
      },
    ];
  }

  /// Navigate to bug reports
  void _navigateToBugReports() {
    Get.snackbar(
      'Bug Reports',
      'Bug reporting feature coming soon',
      backgroundColor: Get.theme.colorScheme.primary,
      colorText: Get.theme.colorScheme.onPrimary,
    );
  }

  /// Navigate to test cases
  void _navigateToTestCases() {
    Get.snackbar(
      'Test Cases',
      'Test case management feature coming soon',
      backgroundColor: Get.theme.colorScheme.primary,
      colorText: Get.theme.colorScheme.onPrimary,
    );
  }

  /// Navigate to test results
  void _navigateToTestResults() {
    Get.snackbar(
      'Test Results',
      'Test results feature coming soon',
      backgroundColor: Get.theme.colorScheme.primary,
      colorText: Get.theme.colorScheme.onPrimary,
    );
  }

  /// Navigate to test settings
  void _navigateToTestSettings() {
    Get.snackbar(
      'Test Settings',
      'Test settings feature coming soon',
      backgroundColor: Get.theme.colorScheme.primary,
      colorText: Get.theme.colorScheme.onPrimary,
    );
  }

  /// Get tester statistics
  Map<String, dynamic> getTesterStats() {
    return {
      'activeBugs': activeBugs.value,
      'resolvedBugs': resolvedBugs.value,
      'testCases': testCases.value,
      'testResults': testResults.value,
    };
  }
}
