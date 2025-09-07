import 'package:get/get.dart';
import 'package:angrogo_dash/core/controllers/user_controller.dart';

class DemoHomeController extends GetxController {
  final UserController userController = Get.find<UserController>();

  // Demo-specific reactive variables
  final RxInt exploredFeatures = 0.obs;
  final RxInt tourSteps = 0.obs;
  final RxInt helpArticles = 0.obs;
  final RxInt feedbackSubmitted = 0.obs;

  @override
  void onInit() {
    super.onInit();
    _loadDemoData();
  }

  /// Load demo-specific data
  void _loadDemoData() {
    // Simulate loading demo data
    exploredFeatures.value = 8;
    tourSteps.value = 5;
    helpArticles.value = 12;
    feedbackSubmitted.value = 2;
  }

  /// Refresh demo data
  void refreshDemoData() {
    _loadDemoData();
    Get.snackbar(
      'Demo Data Refreshed',
      'All demo data has been updated',
      backgroundColor: Get.theme.colorScheme.primary,
      colorText: Get.theme.colorScheme.onPrimary,
    );
  }

  /// Get demo features
  List<Map<String, dynamic>> getDemoFeatures() {
    return [
      {
        'icon': '🔍',
        'title': 'Explore App',
        'subtitle': 'Discover features',
        'action': () => _navigateToExploreApp(),
      },
      {
        'icon': '🚀',
        'title': 'Take Tour',
        'subtitle': 'Guided tour',
        'action': () => _navigateToTakeTour(),
      },
      {
        'icon': '❓',
        'title': 'Help & Support',
        'subtitle': 'Get assistance',
        'action': () => _navigateToHelpSupport(),
      },
      {
        'icon': '💭',
        'title': 'Feedback',
        'subtitle': 'Share your thoughts',
        'action': () => _navigateToFeedback(),
      },
    ];
  }

  /// Navigate to explore app
  void _navigateToExploreApp() {
    Get.snackbar(
      'Explore App',
      'Explore the application features',
      backgroundColor: Get.theme.colorScheme.primary,
      colorText: Get.theme.colorScheme.onPrimary,
    );
  }

  /// Navigate to take tour
  void _navigateToTakeTour() {
    Get.snackbar(
      'Take Tour',
      'Take a guided tour of the app',
      backgroundColor: Get.theme.colorScheme.primary,
      colorText: Get.theme.colorScheme.onPrimary,
    );
  }

  /// Navigate to help support
  void _navigateToHelpSupport() {
    Get.snackbar(
      'Help & Support',
      'Access help and support resources',
      backgroundColor: Get.theme.colorScheme.primary,
      colorText: Get.theme.colorScheme.onPrimary,
    );
  }

  /// Navigate to feedback
  void _navigateToFeedback() {
    Get.snackbar(
      'Feedback',
      'Share your feedback with us',
      backgroundColor: Get.theme.colorScheme.primary,
      colorText: Get.theme.colorScheme.onPrimary,
    );
  }

  /// Get demo statistics
  Map<String, dynamic> getDemoStats() {
    return {
      'exploredFeatures': exploredFeatures.value,
      'tourSteps': tourSteps.value,
      'helpArticles': helpArticles.value,
      'feedbackSubmitted': feedbackSubmitted.value,
    };
  }
}
