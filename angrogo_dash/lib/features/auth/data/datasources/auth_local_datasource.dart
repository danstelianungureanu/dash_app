import '../../../../core/storage/local_storage_service.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../shared/models/user_model.dart';
import '../../../../core/errors/app_exceptions.dart';

/// Abstract interface for local authentication data source
abstract class AuthLocalDataSource {
  /// Saves user authentication data locally
  Future<void> saveAuthData({
    required UserModel user,
    required String token,
    required DateTime expiresAt,
  });

  /// Retrieves saved authentication data
  Future<Map<String, dynamic>?> getAuthData();

  /// Clears all authentication data
  Future<void> clearAuthData();

  /// Checks if user is authenticated locally
  Future<bool> isAuthenticated();

  /// Gets the stored user data
  Future<UserModel?> getUser();

  /// Gets the stored authentication token
  Future<String?> getToken();

  /// Gets the token expiration time
  Future<DateTime?> getTokenExpiration();

  /// Updates the stored user data
  Future<void> updateUser(UserModel user);

  /// Refreshes the authentication token
  Future<void> refreshToken(String newToken, DateTime newExpiresAt);
}

/// Implementation of AuthLocalDataSource using LocalStorageService
class AuthLocalDataSourceImpl implements AuthLocalDataSource {
  final LocalStorageService _storageService;

  const AuthLocalDataSourceImpl(this._storageService);

  @override
  Future<void> saveAuthData({
    required UserModel user,
    required String token,
    required DateTime expiresAt,
  }) async {
    try {
      await _storageService.saveString(AppConstants.keyUserName, user.name);
      await _storageService.saveString(AppConstants.keyUserRole, user.role);
      await _storageService.saveBool(AppConstants.keyIsLoggedIn, true);
      await _storageService.saveString(AppConstants.keySessionToken, token);
      await _storageService.saveString(
        AppConstants.keyLastLoginTime,
        expiresAt.toIso8601String(),
      );
      await _storageService.saveBool(AppConstants.keyIsOnline, true);
    } catch (e) {
      throw StorageException(
        'Failed to save authentication data',
        code: 'SAVE_AUTH_DATA_ERROR',
        details: e,
      );
    }
  }

  @override
  Future<Map<String, dynamic>?> getAuthData() async {
    try {
      final userName = await _storageService.getString(
        AppConstants.keyUserName,
      );
      final userRole = await _storageService.getString(
        AppConstants.keyUserRole,
      );
      final isLoggedIn = await _storageService.getBool(
        AppConstants.keyIsLoggedIn,
      );
      final sessionToken = await _storageService.getString(
        AppConstants.keySessionToken,
      );
      final lastLoginTime = await _storageService.getString(
        AppConstants.keyLastLoginTime,
      );
      final isOnline = await _storageService.getBool(AppConstants.keyIsOnline);

      if (userName == null || userRole == null || isLoggedIn != true) {
        return null;
      }

      return {
        'userName': userName,
        'userRole': userRole,
        'isLoggedIn': isLoggedIn,
        'sessionToken': sessionToken,
        'lastLoginTime': lastLoginTime,
        'isOnline': isOnline,
      };
    } catch (e) {
      throw StorageException(
        'Failed to retrieve authentication data',
        code: 'GET_AUTH_DATA_ERROR',
        details: e,
      );
    }
  }

  @override
  Future<void> clearAuthData() async {
    try {
      await _storageService.remove(AppConstants.keyUserName);
      await _storageService.remove(AppConstants.keyUserRole);
      await _storageService.remove(AppConstants.keyIsLoggedIn);
      await _storageService.remove(AppConstants.keySessionToken);
      await _storageService.remove(AppConstants.keyLastLoginTime);
      await _storageService.remove(AppConstants.keyIsOnline);
    } catch (e) {
      throw StorageException(
        'Failed to clear authentication data',
        code: 'CLEAR_AUTH_DATA_ERROR',
        details: e,
      );
    }
  }

  @override
  Future<bool> isAuthenticated() async {
    try {
      final authData = await getAuthData();
      if (authData == null) return false;

      final isLoggedIn = authData['isLoggedIn'] as bool? ?? false;
      final sessionToken = authData['sessionToken'] as String?;
      final lastLoginTime = authData['lastLoginTime'] as String?;

      if (!isLoggedIn || sessionToken == null || lastLoginTime == null) {
        return false;
      }

      // Check if token is expired
      try {
        final expirationTime = DateTime.parse(lastLoginTime);
        final now = DateTime.now();
        final maxSessionAge = Duration(days: AppConstants.maxSessionDays);

        return now.difference(expirationTime) <= maxSessionAge;
      } catch (e) {
        return false;
      }
    } catch (e) {
      return false;
    }
  }

  @override
  Future<UserModel?> getUser() async {
    try {
      final authData = await getAuthData();
      if (authData == null) return null;

      final userName = authData['userName'] as String?;
      final userRole = authData['userRole'] as String?;

      if (userName == null || userRole == null) return null;

      return UserModel(
        id: 'local_user', // Local users don't have remote IDs
        email: '', // Email not stored locally for security
        name: userName,
        role: userRole,
        createdAt: DateTime.now(),
        lastLoginAt: DateTime.now(),
        isActive: true,
      );
    } catch (e) {
      return null;
    }
  }

  @override
  Future<String?> getToken() async {
    try {
      final authData = await getAuthData();
      return authData?['sessionToken'] as String?;
    } catch (e) {
      return null;
    }
  }

  @override
  Future<DateTime?> getTokenExpiration() async {
    try {
      final authData = await getAuthData();
      final lastLoginTime = authData?['lastLoginTime'] as String?;

      if (lastLoginTime == null) return null;

      return DateTime.parse(lastLoginTime);
    } catch (e) {
      return null;
    }
  }

  @override
  Future<void> updateUser(UserModel user) async {
    try {
      await _storageService.saveString(AppConstants.keyUserName, user.name);
      await _storageService.saveString(AppConstants.keyUserRole, user.role);
    } catch (e) {
      throw StorageException(
        'Failed to update user data',
        code: 'UPDATE_USER_ERROR',
        details: e,
      );
    }
  }

  @override
  Future<void> refreshToken(String newToken, DateTime newExpiresAt) async {
    try {
      await _storageService.saveString(AppConstants.keySessionToken, newToken);
      await _storageService.saveString(
        AppConstants.keyLastLoginTime,
        newExpiresAt.toIso8601String(),
      );
    } catch (e) {
      throw StorageException(
        'Failed to refresh token',
        code: 'REFRESH_TOKEN_ERROR',
        details: e,
      );
    }
  }
}
