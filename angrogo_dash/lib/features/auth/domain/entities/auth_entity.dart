import '../../../../shared/models/user_model.dart';

/// Authentication entity representing the result of an authentication operation
abstract class AuthEntity {
  final bool isSuccess;
  final String message;
  final UserModel? user;
  final String? token;
  final DateTime? expiresAt;

  const AuthEntity({
    required this.isSuccess,
    required this.message,
    this.user,
    this.token,
    this.expiresAt,
  });
}

/// Success authentication entity
class AuthSuccessEntity extends AuthEntity {
  const AuthSuccessEntity({
    required UserModel super.user,
    required String super.token,
    required DateTime super.expiresAt,
    super.message = 'Authentication successful',
  }) : super(isSuccess: true);
}

/// Failure authentication entity
class AuthFailureEntity extends AuthEntity {
  const AuthFailureEntity({
    required super.message,
    super.user,
    super.token,
    super.expiresAt,
  }) : super(isSuccess: false);
}

/// Login credentials entity
class LoginCredentialsEntity {
  final String email;
  final String password;
  final bool rememberMe;

  const LoginCredentialsEntity({
    required this.email,
    required this.password,
    this.rememberMe = false,
  });

  /// Validates login credentials
  bool get isValid {
    return email.isNotEmpty && password.isNotEmpty;
  }

  /// Creates a copy with updated fields
  LoginCredentialsEntity copyWith({
    String? email,
    String? password,
    bool? rememberMe,
  }) {
    return LoginCredentialsEntity(
      email: email ?? this.email,
      password: password ?? this.password,
      rememberMe: rememberMe ?? this.rememberMe,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is LoginCredentialsEntity &&
        other.email == email &&
        other.password == password &&
        other.rememberMe == rememberMe;
  }

  @override
  int get hashCode {
    return Object.hash(email, password, rememberMe);
  }

  @override
  String toString() {
    return 'LoginCredentialsEntity(email: $email, rememberMe: $rememberMe)';
  }
}
