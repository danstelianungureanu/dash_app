import '../constants/app_constants.dart';

/// Utility class for common validations
class ValidationUtils {
  /// Validates email format
  static bool isValidEmail(String email) {
    if (email.isEmpty) return false;

    final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    return emailRegex.hasMatch(email.trim());
  }

  /// Validates password strength
  static bool isValidPassword(String password) {
    if (password.length < AppConstants.minPasswordLength ||
        password.length > AppConstants.maxPasswordLength) {
      return false;
    }

    // At least one letter and one number
    final hasLetter = RegExp(r'[a-zA-Z]').hasMatch(password);
    final hasNumber = RegExp(r'[0-9]').hasMatch(password);

    return hasLetter && hasNumber;
  }

  /// Validates username
  static bool isValidUsername(String username) {
    if (username.isEmpty || username.length < 3) return false;

    // Only alphanumeric characters and underscores
    final usernameRegex = RegExp(r'^[a-zA-Z0-9_]+$');
    return usernameRegex.hasMatch(username);
  }

  /// Validates phone number
  static bool isValidPhoneNumber(String phone) {
    if (phone.isEmpty) return false;

    // Basic phone number validation (can be customized)
    final phoneRegex = RegExp(r'^\+?[\d\s\-\(\)]+$');
    return phoneRegex.hasMatch(phone.trim());
  }

  /// Validates required field
  static bool isRequired(String? value) {
    return value != null && value.trim().isNotEmpty;
  }

  /// Validates minimum length
  static bool hasMinLength(String value, int minLength) {
    return value.trim().length >= minLength;
  }

  /// Validates maximum length
  static bool hasMaxLength(String value, int maxLength) {
    return value.trim().length <= maxLength;
  }

  /// Validates date format
  static bool isValidDateFormat(String date, String format) {
    try {
      // This is a basic implementation - you might want to use intl package
      final parsed = DateTime.parse(date);
      return parsed.isAfter(DateTime(1900)) && parsed.isBefore(DateTime(2100));
    } catch (e) {
      return false;
    }
  }

  /// Validates numeric value
  static bool isNumeric(String value) {
    if (value.isEmpty) return false;
    return double.tryParse(value) != null;
  }

  /// Validates integer value
  static bool isInteger(String value) {
    if (value.isEmpty) return false;
    return int.tryParse(value) != null;
  }

  /// Validates URL format
  static bool isValidUrl(String url) {
    if (url.isEmpty) return false;

    try {
      final uri = Uri.parse(url);
      return uri.hasScheme && uri.hasAuthority;
    } catch (e) {
      return false;
    }
  }

  /// Validates credit card number (basic Luhn algorithm)
  static bool isValidCreditCard(String cardNumber) {
    if (cardNumber.isEmpty) return false;

    // Remove spaces and dashes
    final cleanNumber = cardNumber.replaceAll(RegExp(r'[\s\-]'), '');

    if (cleanNumber.length < 13 || cleanNumber.length > 19) return false;

    // Luhn algorithm
    int sum = 0;
    bool alternate = false;

    for (int i = cleanNumber.length - 1; i >= 0; i--) {
      int n = int.parse(cleanNumber[i]);
      if (alternate) {
        n *= 2;
        if (n > 9) {
          n = (n % 10) + 1;
        }
      }
      sum += n;
      alternate = !alternate;
    }

    return sum % 10 == 0;
  }

  /// Gets validation error message for email
  static String? getEmailErrorMessage(String email) {
    if (email.isEmpty) {
      return 'Email-ul este obligatoriu';
    }

    if (!isValidEmail(email)) {
      return 'Format email invalid';
    }

    return null;
  }

  /// Gets validation error message for password
  static String? getPasswordErrorMessage(String password) {
    if (password.isEmpty) {
      return 'Parola este obligatorie';
    }

    if (password.length < AppConstants.minPasswordLength) {
      return 'Parola trebuie să aibă cel puțin ${AppConstants.minPasswordLength} caractere';
    }

    if (password.length > AppConstants.maxPasswordLength) {
      return 'Parola nu poate avea mai mult de ${AppConstants.maxPasswordLength} caractere';
    }

    if (!isValidPassword(password)) {
      return 'Parola trebuie să conțină cel puțin o literă și o cifră';
    }

    return null;
  }

  /// Gets validation error message for username
  static String? getUsernameErrorMessage(String username) {
    if (username.isEmpty) {
      return 'Numele de utilizator este obligatoriu';
    }

    if (username.length < 3) {
      return 'Numele de utilizator trebuie să aibă cel puțin 3 caractere';
    }

    if (!isValidUsername(username)) {
      return 'Numele de utilizator poate conține doar litere, cifre și underscore';
    }

    return null;
  }
}
