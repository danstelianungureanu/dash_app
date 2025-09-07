import 'package:get/get.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'dart:async'; // Added for Timer
import 'package:angrogo_dash/core/theme/app_pallete.dart';

class SmartRefreshController extends GetxController {
  static SmartRefreshController get to => Get.find();

  final RefreshController refreshController = RefreshController();

  // Stare pentru refresh
  final _isRefreshing = false.obs;
  final _lastRefreshTime = DateTime.now().obs;
  final _refreshCount = 0.obs;

  // Stare pentru notificări și mesaje
  final _hasNewNotifications = false.obs;
  final _hasNewMessages = false.obs;
  final _notificationCount = 0.obs;
  final _messageCount = 0.obs;

  // Getters
  bool get isRefreshing => _isRefreshing.value;
  DateTime get lastRefreshTime => _lastRefreshTime.value;
  int get refreshCount => _refreshCount.value;
  bool get hasNewNotifications => _hasNewNotifications.value;
  bool get hasNewMessages => _hasNewMessages.value;
  int get notificationCount => _notificationCount.value;
  int get messageCount => _messageCount.value;

  @override
  void onInit() {
    super.onInit();
    // Inițializăm refresh-ul automat
    _startAutoRefresh();
  }

  @override
  void onClose() {
    refreshController.dispose();
    super.onClose();
  }

  // Refresh manual
  Future<void> onRefresh() async {
    _isRefreshing.value = true;

    try {
      // Simulăm refresh-ul datelor
      await Future.delayed(const Duration(milliseconds: 1500));

      // Actualizăm timestamp-ul
      _lastRefreshTime.value = DateTime.now();
      _refreshCount.value++;

      // Simulăm verificarea pentru notificări noi
      await _checkForNewNotifications();

      // Simulăm verificarea pentru mesaje noi
      await _checkForNewMessages();

      // Succes
      refreshController.refreshCompleted();
    } catch (e) {
      // Eroare
      refreshController.refreshFailed();
    } finally {
      _isRefreshing.value = false;
    }
  }

  // Refresh automat pentru notificări
  Future<void> _startAutoRefresh() async {
    // Refresh automat la fiecare 30 de secunde
    Timer.periodic(const Duration(seconds: 30), (timer) async {
      if (Get.isRegistered<SmartRefreshController>()) {
        await _checkForNewNotifications();
        await _checkForNewMessages();
      } else {
        timer.cancel();
      }
    });
  }

  // Verifică notificări noi
  Future<void> _checkForNewNotifications() async {
    try {
      // Aici ar trebui să facem un API call real
      // Pentru moment simulăm
      final hasNew = _simulateNewNotifications();
      _hasNewNotifications.value = hasNew;

      if (hasNew) {
        _notificationCount.value++;
        // Aici am putea afișa un snackbar sau notificare
        _showNotificationUpdate();
      }
    } catch (e) {
      // Log error
    }
  }

  // Verifică mesaje noi
  Future<void> _checkForNewMessages() async {
    try {
      // Aici ar trebui să facem un API call real
      // Pentru moment simulăm
      final hasNew = _simulateNewMessages();
      _hasNewMessages.value = hasNew;

      if (hasNew) {
        _messageCount.value++;
        // Aici am putea afișa un snackbar sau notificare
        _showMessageUpdate();
      }
    } catch (e) {
      // Log error
    }
  }

  // Simulare notificări noi (înlocuiește cu API real)
  bool _simulateNewNotifications() {
    // Simulăm 20% șanse de notificări noi
    return DateTime.now().millisecond % 5 == 0;
  }

  // Simulare mesaje noi (înlocuiește cu API real)
  bool _simulateNewMessages() {
    // Simulăm 15% șanse de mesaje noi
    return DateTime.now().millisecond % 7 == 0;
  }

  // Afișează notificarea de update
  void _showNotificationUpdate() {
    Get.snackbar(
      'Notificări noi!',
      'Ai ${_notificationCount.value} notificări noi',
      snackPosition: SnackPosition.TOP,
      duration: const Duration(seconds: 3),
      backgroundColor: AppPallete.primaryColor,
      colorText: AppPallete.whiteColor,
    );
  }

  // Afișează notificarea de mesaje
  void _showMessageUpdate() {
    Get.snackbar(
      'Mesaje noi!',
      'Ai ${_messageCount.value} mesaje noi',
      snackPosition: SnackPosition.TOP,
      duration: const Duration(seconds: 3),
      backgroundColor: AppPallete.primaryColor,
      colorText: AppPallete.whiteColor,
    );
  }

  // Reset counter-ul de notificări
  void resetNotificationCount() {
    _notificationCount.value = 0;
    _hasNewNotifications.value = false;
  }

  // Reset counter-ul de mesaje
  void resetMessageCount() {
    _messageCount.value = 0;
    _hasNewMessages.value = false;
  }

  // Forțează un refresh
  Future<void> forceRefresh() async {
    await onRefresh();
  }

  // Verifică dacă trebuie să afișăm indicatorul de refresh
  bool shouldShowRefreshIndicator() {
    return _hasNewNotifications.value || _hasNewMessages.value;
  }

  // Obține timestamp-ul ultimului refresh formatat
  String get formattedLastRefresh {
    final now = DateTime.now();
    final difference = now.difference(_lastRefreshTime.value);

    if (difference.inMinutes < 1) {
      return 'Acum';
    } else if (difference.inMinutes < 60) {
      return '${difference.inMinutes}m în urmă';
    } else if (difference.inHours < 24) {
      return '${difference.inHours}h în urmă';
    } else {
      return '${difference.inDays}z în urmă';
    }
  }
}
