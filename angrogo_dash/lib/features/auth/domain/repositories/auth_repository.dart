import '../entities/auth_entity.dart';

/// Abstract repository interface for authentication operations
abstract class AuthRepository {
  /// Authenticates a user with email and password
  Future<AuthEntity> login(String email, String password);

  /// Logs out the current user
  Future<bool> logout();

  /// Refreshes the authentication token
  Future<AuthEntity> refreshToken(String refreshToken);

  /// Checks if the user is currently authenticated
  Future<bool> isAuthenticated();

  /// Gets the current authenticated user
  Future<AuthEntity?> getCurrentUser();

  /// Validates if the provided credentials are valid
  Future<bool> validateCredentials(String email, String password);

  /// Changes the user's password
  Future<bool> changePassword(String currentPassword, String newPassword);

  /// Requests a password reset
  Future<bool> requestPasswordReset(String email);

  /// Resets the password using a reset token
  Future<bool> resetPassword(String resetToken, String newPassword);

  /// Registers a new user
  Future<AuthEntity> register({
    required String email,
    required String password,
    required String name,
    String? role,
  });

  /// Verifies the user's email
  Future<bool> verifyEmail(String verificationToken);

  /// Sends email verification
  Future<bool> sendEmailVerification(String email);
}
