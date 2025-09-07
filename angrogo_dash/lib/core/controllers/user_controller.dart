import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class UserController extends GetxController {
  // 🔹 acces global la controller
  static UserController get to {
    if (!Get.isRegistered<UserController>()) {
      Get.put(UserController(), permanent: true);
    }
    return Get.find<UserController>();
  }

  // 🔹 variabile reactive private
  final RxString _userName = ''.obs;
  final RxString _userRole = ''.obs;
  final RxBool _isLoggedIn = false.obs;
  final RxBool _isOnline = true.obs;
  final RxString _sessionToken = ''.obs;
  final Rx<DateTime> _lastLoginTime = DateTime.now().obs;

  // 🔹 chei pentru SharedPreferences
  static const String _keyUserName = 'user_name';
  static const String _keyUserRole = 'user_role';
  static const String _keyIsLoggedIn = 'is_logged_in';
  static const String _keySessionToken = 'session_token';
  static const String _keyLastLoginTime = 'last_login_time';
  static const String _keyIsOnline = 'is_online';

  // 🔹 getter-e pentru variabile
  String get userName => _userName.value;
  String get userRole => _userRole.value;
  bool get isLoggedIn => _isLoggedIn.value;
  bool get isOnline => _isOnline.value;
  String get sessionToken => _sessionToken.value;
  DateTime get lastLoginTime => _lastLoginTime.value;

  @override
  void onInit() {
    super.onInit();
    // Încărcăm starea salvată la inițializare
    _loadSavedState();
    // Verificăm starea de autentificare
    _checkAuthenticationState();
  }

  // 🔹 încărcăm starea salvată din SharedPreferences
  Future<void> _loadSavedState() async {
    try {
      final prefs = await SharedPreferences.getInstance();

      final savedUserName = prefs.getString(_keyUserName) ?? '';
      final savedUserRole = prefs.getString(_keyUserRole) ?? '';
      final savedIsLoggedIn = prefs.getBool(_keyIsLoggedIn) ?? false;
      final savedSessionToken = prefs.getString(_keySessionToken) ?? '';
      final savedLastLoginTime = prefs.getString(_keyLastLoginTime) ?? '';
      final savedIsOnline = prefs.getBool(_keyIsOnline) ?? true;

      if (kDebugMode) {
        print('🔍 DEBUG: Loading saved state:');
        print('  - userName: "$savedUserName"');
        print('  - userRole: "$savedUserRole"');
        print('  - isLoggedIn: $savedIsLoggedIn');
        print(
          '  - sessionToken: "${savedSessionToken.isNotEmpty ? "***" : ""}"',
        );
        print('  - lastLoginTime: "$savedLastLoginTime"');
        print('  - isOnline: $savedIsOnline');
      }

      // Setăm valorile salvate
      _userName.value = savedUserName;
      _userRole.value = savedUserRole;
      _isLoggedIn.value = savedIsLoggedIn;
      _sessionToken.value = savedSessionToken;
      _isOnline.value = savedIsOnline;

      // Restaurăm data ultimului login
      if (savedLastLoginTime.isNotEmpty) {
        try {
          _lastLoginTime.value = DateTime.parse(savedLastLoginTime);
        } catch (e) {
          _lastLoginTime.value = DateTime.now();
        }
      }

      if (kDebugMode) {
        print('🔍 DEBUG: State loaded successfully');
      }
    } catch (e) {
      if (kDebugMode) {
        print('🔍 DEBUG: Error loading saved state: $e');
      }
    }
  }

  // 🔹 salvăm starea în SharedPreferences
  Future<void> _saveState() async {
    try {
      final prefs = await SharedPreferences.getInstance();

      await prefs.setString(_keyUserName, _userName.value);
      await prefs.setString(_keyUserRole, _userRole.value);
      await prefs.setBool(_keyIsLoggedIn, _isLoggedIn.value);
      await prefs.setString(_keySessionToken, _sessionToken.value);
      await prefs.setString(
        _keyLastLoginTime,
        _lastLoginTime.value.toIso8601String(),
      );
      await prefs.setBool(_keyIsOnline, _isOnline.value);

      if (kDebugMode) {
        print('🔍 DEBUG: State saved successfully');
      }
    } catch (e) {
      if (kDebugMode) {
        print('🔍 DEBUG: Error saving state: $e');
      }
    }
  }

  // 🔹 verificăm starea de autentificare
  Future<void> _checkAuthenticationState() async {
    if (_isLoggedIn.value && _sessionToken.value.isNotEmpty) {
      // Verificăm dacă sesiunea este încă validă
      final sessionAge = DateTime.now().difference(_lastLoginTime.value);
      final maxSessionAge = const Duration(
        days: 30,
      ); // Sesiunea expiră după 30 zile

      if (sessionAge > maxSessionAge) {
        if (kDebugMode) {
          print('🔍 DEBUG: Session expired, clearing user data');
        }
        clearUserInfo();
      } else {
        if (kDebugMode) {
          print('🔍 DEBUG: Session is still valid, user remains logged in');
        }
        // Userul rămâne logat
        _isOnline.value = true;
        _saveState();
      }
    }
  }

  // 🔹 setter / actualizare user cu sesiune
  void setUserInfo(String name, String role, {String? sessionToken}) {
    if (kDebugMode) {
      print(
        '🔍 DEBUG: UserController.setUserInfo called with name="$name", role="$role"',
      );
    }

    // Setăm valorile
    _userName.value = name;
    _userRole.value = role;
    _isLoggedIn.value = true;
    _isOnline.value = true;
    _lastLoginTime.value = DateTime.now();

    // Generăm un token de sesiune unic dacă nu este furnizat
    if (sessionToken != null) {
      _sessionToken.value = sessionToken;
    } else {
      _sessionToken.value = _generateSessionToken();
    }

    if (kDebugMode) {
      print(
        '🔍 DEBUG: After setUserInfo: userName="${_userName.value}", userRole="${_userRole.value}", isLoggedIn=${_isLoggedIn.value}, sessionToken="${_sessionToken.value.isNotEmpty ? "***" : ""}"',
      );
    }

    // Salvăm starea
    _saveState();

    // Forțăm o actualizare a UI-ului
    update();
  }

  // 🔹 generăm un token de sesiune unic
  String _generateSessionToken() {
    final timestamp = DateTime.now().millisecondsSinceEpoch;
    final random = (timestamp * 1000 + (timestamp % 1000)).toString();
    return 'session_${random}_${_userName.value.hashCode}';
  }

  void updateUser(String name, String role) {
    setUserInfo(name, role);
  }

  // 🔹 șterge informațiile userului
  void clearUserInfo() {
    if (kDebugMode) {
      print('🔍 DEBUG: clearUserInfo called');
    }

    _userName.value = '';
    _userRole.value = '';
    _isLoggedIn.value = false;
    _isOnline.value = false;
    _sessionToken.value = '';
    _lastLoginTime.value = DateTime.now();

    // Salvăm starea actualizată
    _saveState();

    update();
  }

  // 🔹 logout
  void logout() {
    if (kDebugMode) {
      print('🔍 DEBUG: logout called');
    }

    clearUserInfo();
    // Navighează la login și elimină toate paginile din stack
    Get.offAllNamed('/login');
  }

  // 🔹 metoda optională de resetare completă dacă vrei să eliberezi memoria
  void deleteController() {
    clearUserInfo();
    if (Get.isRegistered<UserController>()) {
      Get.delete<UserController>();
    }
  }

  // 🔹 verifică dacă controller-ul are date
  bool get hasUserData =>
      _userName.value.isNotEmpty && _userRole.value.isNotEmpty;

  // 🔹 verifică dacă userul este logat și are date valide
  bool get isUserLoggedIn => _isLoggedIn.value && hasUserData;

  // 🔹 verifică dacă sesiunea este validă
  bool get isSessionValid {
    if (!_isLoggedIn.value || _sessionToken.value.isEmpty) return false;

    final sessionAge = DateTime.now().difference(_lastLoginTime.value);
    final maxSessionAge = const Duration(days: 30);

    return sessionAge <= maxSessionAge;
  }

  // 🔹 refresh sesiunea (reînnoiește timpul de login)
  void refreshSession() {
    if (_isLoggedIn.value) {
      _lastLoginTime.value = DateTime.now();
      _saveState();

      if (kDebugMode) {
        print('🔍 DEBUG: Session refreshed');
      }
    }
  }

  // 🔹 setăm starea online/offline
  void setOnlineStatus(bool isOnline) {
    _isOnline.value = isOnline;
    _saveState();

    if (kDebugMode) {
      print('🔍 DEBUG: Online status set to: $isOnline');
    }
  }

  // 🔹 debug info
  void debugInfo() {
    if (kDebugMode) {
      print('🔍 DEBUG: UserController Debug Info:');
      print('  - userName: "${_userName.value}"');
      print('  - userRole: "${_userRole.value}"');
      print('  - isLoggedIn: $_isLoggedIn');
      print('  - isOnline: $_isOnline');
      print('  - hasUserData: $hasUserData');
      print('  - isUserLoggedIn: $isUserLoggedIn');
      print('  - isSessionValid: $isSessionValid');
      print(
        '  - sessionToken: "${_sessionToken.value.isNotEmpty ? "***" : ""}"',
      );
      print('  - lastLoginTime: ${_lastLoginTime.value}');
      print('  - Controller Hash: $hashCode');
    }
  }
}
