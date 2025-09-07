import '../entities/auth_entity.dart';
import '../repositories/auth_repository.dart';
import '../../../../core/errors/app_exceptions.dart';
import '../../../../core/utils/validation_utils.dart';

/// Use case for user login
class LoginUseCase {
  final AuthRepository _authRepository;

  const LoginUseCase(this._authRepository);

  /// Executes the login use case
  Future<AuthEntity> execute(String email, String password) async {
    try {
      // Validate input parameters
      if (!ValidationUtils.isValidEmail(email)) {
        throw ValidationException(
          'Invalid email format',
          code: 'INVALID_EMAIL',
        );
      }

      if (!ValidationUtils.isValidPassword(password)) {
        throw ValidationException(
          'Invalid password format',
          code: 'INVALID_PASSWORD',
        );
      }

      // Validate credentials before attempting login
      final areCredentialsValid = await _authRepository.validateCredentials(
        email,
        password,
      );
      if (!areCredentialsValid) {
        throw AuthenticationException(
          'Invalid email or password',
          code: 'INVALID_CREDENTIALS',
        );
      }

      // Attempt login
      final authResult = await _authRepository.login(email, password);

      if (!authResult.isSuccess) {
        throw AuthenticationException(authResult.message, code: 'LOGIN_FAILED');
      }

      return authResult;
    } on AppException {
      rethrow;
    } catch (e) {
      throw AuthenticationException(
        'An unexpected error occurred during login',
        code: 'LOGIN_ERROR',
        details: e,
      );
    }
  }

  /// Validates login credentials without attempting login
  Future<bool> validateCredentials(String email, String password) async {
    try {
      if (!ValidationUtils.isValidEmail(email)) {
        return false;
      }

      if (!ValidationUtils.isValidPassword(password)) {
        return false;
      }

      return await _authRepository.validateCredentials(email, password);
    } catch (e) {
      return false;
    }
  }
}
