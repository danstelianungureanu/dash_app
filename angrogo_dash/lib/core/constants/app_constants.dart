class AppConstants {
  // App Info
  static const String appName = 'AngroGo';
  static const String appVersion = '1.0.0';

  // Session Management
  static const int maxSessionDays = 30;
  static const int sessionRefreshDelayMs = 100;

  // Storage Keys
  static const String keyUserName = 'user_name';
  static const String keyUserRole = 'user_role';
  static const String keyIsLoggedIn = 'is_logged_in';
  static const String keySessionToken = 'session_token';
  static const String keyLastLoginTime = 'last_login_time';
  static const String keyIsOnline = 'is_online';

  // API Constants
  static const int apiTimeoutSeconds = 30;
  static const int maxRetryAttempts = 3;

  // UI Constants
  static const double defaultPadding = 16.0;
  static const double defaultBorderRadius = 12.0;
  static const double defaultIconSize = 24.0;

  // Validation Constants
  static const int minPasswordLength = 6;
  static const int maxPasswordLength = 50;

  // Debug Constants
  static const bool enableDebugLogging = true;
  static const bool enablePerformanceLogging = false;
}
