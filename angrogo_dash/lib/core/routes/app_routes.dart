import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:angrogo_dash/features/auth/prezentation/pages/login.dart';
import 'package:angrogo_dash/features/home/presentation/admin_home/admin_home_page.dart';
import 'package:angrogo_dash/features/home/presentation/manager_home/manager_home_page.dart';
import 'package:angrogo_dash/features/home/presentation/manager_home/stock_page.dart';
import 'package:angrogo_dash/features/home/presentation/user_home/user_home_page.dart';
import 'package:angrogo_dash/features/home/presentation/tester_home/tester_home_page.dart';
import 'package:angrogo_dash/features/home/presentation/demo_home/demo_home_page.dart';
import 'package:angrogo_dash/core/controllers/user_controller.dart';

class AppRoutes {
  static const String login = '/login';
  static const String adminHome = '/admin-home';
  static const String managerHome = '/manager-home';
  static const String stock = '/stock';
  static const String userHome = '/user-home';
  static const String testerHome = '/tester-home';
  static const String demoHome = '/demo-home';

  static List<GetPage> getPages = [
    GetPage(name: login, page: () => const LoginPage()),
    GetPage(name: adminHome, page: () => const AdminHomePage()),
    GetPage(name: managerHome, page: () => const ManagerHomePage()),
    GetPage(name: stock, page: () => const StockPage()),
    GetPage(name: userHome, page: () => const UserHomePage()),
    GetPage(name: testerHome, page: () => const TesterHomePage()),
    GetPage(name: demoHome, page: () => const DemoHomePage()),
  ];

  /// Navigate to home page based on user role
  static void goToHome() {
    if (kDebugMode) {
      print('🔍 DEBUG: AppRoutes.goToHome() called');
    }

    // Ensure UserController is available
    if (!Get.isRegistered<UserController>()) {
      if (kDebugMode) {
        print('🔍 DEBUG: UserController not registered, creating new instance');
      }
      Get.put(UserController(), permanent: true);
    }

    final userController = Get.find<UserController>();
    final userRole = userController.userRole;

    if (kDebugMode) {
      print('🔍 DEBUG: Raw user role: "$userRole"');
      print('🔍 DEBUG: User role type: ${userRole.runtimeType}');
      print('🔍 DEBUG: User role is empty: ${userRole.isEmpty}');
      print('🔍 DEBUG: User role is null: ${userRole == null}');
    }

    // Fallback dacă userRole este gol sau null
    if (userRole.isEmpty) {
      if (kDebugMode) {
        print('🔍 DEBUG: User role is empty or null, using default "admin"');
      }
      final defaultRoute = adminHome;
      if (kDebugMode) {
        print('🔍 DEBUG: Navigating to default route: $defaultRoute');
      }
      try {
        Get.offAllNamed(defaultRoute);
        if (kDebugMode) {
          print('🔍 DEBUG: Default navigation successful');
        }
      } catch (e) {
        if (kDebugMode) {
          print('🔍 DEBUG: Default navigation failed: $e');
        }
      }
      return;
    }

    final userRoleLower = userRole.toLowerCase();
    if (kDebugMode) {
      print('🔍 DEBUG: Normalized user role: "$userRoleLower"');
    }

    String route;
    switch (userRoleLower) {
      case 'admin':
        route = adminHome;
        break;
      case 'manager':
        route = managerHome;
        break;
      case 'user':
        route = userHome;
        break;
      case 'tester':
        route = testerHome;
        break;
      case 'demo':
        route = demoHome;
        break;
      default:
        route = adminHome; // Default fallback
        break;
    }

    if (kDebugMode) {
      print('🔍 DEBUG: Navigating to route: $route');
    }

    try {
      Get.offAllNamed(route);
      if (kDebugMode) {
        print('🔍 DEBUG: Navigation successful');
      }
    } catch (e) {
      if (kDebugMode) {
        print('🔍 DEBUG: Navigation failed: $e');
        print('🔍 DEBUG: Trying alternative navigation method');
      }
      // Fallback la navigare alternativă
      Get.offAllNamed(route);
    }
  }

  /// Navigate to login page
  static void goToLogin() {
    Get.offAllNamed(login);
  }

  static void goBack() {
    Get.back();
  }

  static void goToPage(String routeName) {
    Get.toNamed(routeName);
  }

  static void replacePage(String routeName) {
    Get.offNamed(routeName);
  }

  static void replaceAllPages(String routeName) {
    Get.offAllNamed(routeName);
  }
}
