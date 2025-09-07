import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter/foundation.dart';
import '../errors/app_exceptions.dart';

/// Service for managing local storage operations
abstract class LocalStorageService {
  Future<void> saveString(String key, String value);
  Future<String?> getString(String key);
  Future<void> saveBool(String key, bool value);
  Future<bool?> getBool(String key);
  Future<void> saveInt(String key, int value);
  Future<int?> getInt(String key);
  Future<void> saveDouble(String key, double value);
  Future<double?> getDouble(String key);
  Future<void> remove(String key);
  Future<void> clear();
  Future<bool> containsKey(String key);
}

/// Implementation of LocalStorageService using SharedPreferences
class SharedPreferencesStorageService implements LocalStorageService {
  static SharedPreferencesStorageService? _instance;
  static SharedPreferences? _prefs;

  SharedPreferencesStorageService._();

  /// Singleton instance
  static Future<SharedPreferencesStorageService> getInstance() async {
    _instance ??= SharedPreferencesStorageService._();
    _prefs ??= await SharedPreferences.getInstance();
    return _instance!;
  }

  @override
  Future<void> saveString(String key, String value) async {
    try {
      await _prefs?.setString(key, value);
      if (kDebugMode) {
        print('🔍 DEBUG: Saved string for key "$key"');
      }
    } catch (e) {
      throw StorageException(
        'Failed to save string for key: $key',
        code: 'SAVE_STRING_ERROR',
        details: e,
      );
    }
  }

  @override
  Future<String?> getString(String key) async {
    try {
      final value = _prefs?.getString(key);
      if (kDebugMode) {
        print(
          '🔍 DEBUG: Retrieved string for key "$key": ${value != null ? "***" : "null"}',
        );
      }
      return value;
    } catch (e) {
      throw StorageException(
        'Failed to get string for key: $key',
        code: 'GET_STRING_ERROR',
        details: e,
      );
    }
  }

  @override
  Future<void> saveBool(String key, bool value) async {
    try {
      await _prefs?.setBool(key, value);
      if (kDebugMode) {
        print('🔍 DEBUG: Saved bool for key "$key": $value');
      }
    } catch (e) {
      throw StorageException(
        'Failed to save bool for key: $key',
        code: 'SAVE_BOOL_ERROR',
        details: e,
      );
    }
  }

  @override
  Future<bool?> getBool(String key) async {
    try {
      final value = _prefs?.getBool(key);
      if (kDebugMode) {
        print('🔍 DEBUG: Retrieved bool for key "$key": $value');
      }
      return value;
    } catch (e) {
      throw StorageException(
        'Failed to get bool for key: $key',
        code: 'GET_BOOL_ERROR',
        details: e,
      );
    }
  }

  @override
  Future<void> saveInt(String key, int value) async {
    try {
      await _prefs?.setInt(key, value);
      if (kDebugMode) {
        print('🔍 DEBUG: Saved int for key "$key": $value');
      }
    } catch (e) {
      throw StorageException(
        'Failed to save int for key: $key',
        code: 'SAVE_INT_ERROR',
        details: e,
      );
    }
  }

  @override
  Future<int?> getInt(String key) async {
    try {
      final value = _prefs?.getInt(key);
      if (kDebugMode) {
        print('🔍 DEBUG: Retrieved int for key "$key": $value');
      }
      return value;
    } catch (e) {
      throw StorageException(
        'Failed to get int for key: $key',
        code: 'GET_INT_ERROR',
        details: e,
      );
    }
  }

  @override
  Future<void> saveDouble(String key, double value) async {
    try {
      await _prefs?.setDouble(key, value);
      if (kDebugMode) {
        print('🔍 DEBUG: Saved double for key "$key": $value');
      }
    } catch (e) {
      throw StorageException(
        'Failed to save double for key: $key',
        code: 'SAVE_DOUBLE_ERROR',
        details: e,
      );
    }
  }

  @override
  Future<double?> getDouble(String key) async {
    try {
      final value = _prefs?.getDouble(key);
      if (kDebugMode) {
        print('🔍 DEBUG: Retrieved double for key "$key": $value');
      }
      return value;
    } catch (e) {
      throw StorageException(
        'Failed to get double for key: $key',
        code: 'GET_DOUBLE_ERROR',
        details: e,
      );
    }
  }

  @override
  Future<void> remove(String key) async {
    try {
      await _prefs?.remove(key);
      if (kDebugMode) {
        print('🔍 DEBUG: Removed key "$key"');
      }
    } catch (e) {
      throw StorageException(
        'Failed to remove key: $key',
        code: 'REMOVE_ERROR',
        details: e,
      );
    }
  }

  @override
  Future<void> clear() async {
    try {
      await _prefs?.clear();
      if (kDebugMode) {
        print('🔍 DEBUG: Cleared all storage');
      }
    } catch (e) {
      throw StorageException(
        'Failed to clear storage',
        code: 'CLEAR_ERROR',
        details: e,
      );
    }
  }

  @override
  Future<bool> containsKey(String key) async {
    try {
      final contains = _prefs?.containsKey(key) ?? false;
      if (kDebugMode) {
        print('🔍 DEBUG: Storage contains key "$key": $contains');
      }
      return contains;
    } catch (e) {
      throw StorageException(
        'Failed to check if storage contains key: $key',
        code: 'CONTAINS_KEY_ERROR',
        details: e,
      );
    }
  }
}
