/// Base exception class for the application
abstract class AppException implements Exception {
  final String message;
  final String? code;
  final dynamic details;

  const AppException(this.message, {this.code, this.details});

  @override
  String toString() =>
      'AppException: $message${code != null ? ' (Code: $code)' : ''}';
}

/// Exception thrown when authentication fails
class AuthenticationException extends AppException {
  const AuthenticationException(super.message, {super.code, super.details});
}

/// Exception thrown when network operations fail
class NetworkException extends AppException {
  const NetworkException(super.message, {super.code, super.details});
}

/// Exception thrown when storage operations fail
class StorageException extends AppException {
  const StorageException(super.message, {super.code, super.details});
}

/// Exception thrown when validation fails
class ValidationException extends AppException {
  const ValidationException(super.message, {super.code, super.details});
}

/// Exception thrown when session expires
class SessionExpiredException extends AppException {
  const SessionExpiredException(super.message, {super.code, super.details});
}

/// Exception thrown when user is not authorized
class UnauthorizedException extends AppException {
  const UnauthorizedException(super.message, {super.code, super.details});
}
