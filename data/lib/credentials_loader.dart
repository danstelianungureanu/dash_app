import 'dart:convert';
import 'dart:io';
import 'package:path_provider/path_provider.dart';

class CredentialsLoader {
  static List<Map<String, dynamic>>? _cachedCredentials;

  /// Încarcă credențialele din fișierul JSON
  static Future<List<Map<String, dynamic>>> loadCredentials() async {
    print(
        '🔍 DEBUG: loadCredentials called, _cachedCredentials is ${_cachedCredentials == null ? 'null' : 'not null'}');

    if (_cachedCredentials != null) {
      print(
          '🔍 DEBUG: Returning cached credentials: ${_cachedCredentials!.length} items');
      return _cachedCredentials!;
    }

    try {
      print('🔍 DEBUG: Loading credentials from file');
      // Încercăm să încărcăm din fișier
      final fileCredentials = await _loadCredentialsFromFile();

      if (fileCredentials.isNotEmpty) {
        print('🔍 DEBUG: Credentials loaded from file successfully');
        _cachedCredentials = fileCredentials;
        return fileCredentials;
      }

      print('🔍 DEBUG: File credentials empty, using fallback');
      // Fallback la credențialele hardcodate
      final fallbackCredentials = _getFallbackCredentials();
      print(
          '🔍 DEBUG: Fallback credentials loaded: ${fallbackCredentials.length} items');
      print(
          '🔍 DEBUG: Fallback credentials type: ${fallbackCredentials.runtimeType}');
      print(
          '🔍 DEBUG: Fallback credentials length: ${fallbackCredentials.length}');

      _cachedCredentials = fallbackCredentials;
      print(
          '🔍 DEBUG: _cachedCredentials set to: ${_cachedCredentials?.length} items');

      return fallbackCredentials;
    } catch (e) {
      print('🔍 DEBUG: Error loading credentials: $e');
      // Fallback la credențialele hardcodate dacă JSON-ul nu poate fi citit
      final fallbackCredentials = _getFallbackCredentials();
      print(
          '🔍 DEBUG: Fallback credentials after error: ${fallbackCredentials.length} items');
      _cachedCredentials = fallbackCredentials;
      return fallbackCredentials;
    }
  }

  /// Credențiale de fallback dacă JSON-ul nu poate fi citit
  static List<Map<String, dynamic>> _getFallbackCredentials() {
    print('🔍 DEBUG: _getFallbackCredentials called');

    print('🔍 DEBUG: Creating first credential map with literal syntax');
    final firstCredential = <String, dynamic>{
      'email': 'admin@angrogo.com',
      'password': 'password123',
      'role': 'admin',
      'name': 'Administrator'
    };
    print('🔍 DEBUG: First credential created: $firstCredential');
    print('🔍 DEBUG: First credential type: ${firstCredential.runtimeType}');
    print('🔍 DEBUG: First credential keys: ${firstCredential.keys.toList()}');
    print(
        '🔍 DEBUG: First credential email key exists: ${firstCredential.containsKey('email')}');
    print(
        '🔍 DEBUG: First credential email value: ${firstCredential['email']}');
    print(
        '🔍 DEBUG: First credential email type: ${firstCredential['email'].runtimeType}');
    print(
        '🔍 DEBUG: First credential email is null: ${firstCredential['email'] == null}');
    print(
        '🔍 DEBUG: First credential email is String: ${firstCredential['email'] is String}');

    print('🔍 DEBUG: Creating credentials list with explicit type');
    final List<Map<String, dynamic>> credentials = [
      firstCredential,
      <String, dynamic>{
        'email': 'user@angrogo.com',
        'password': 'user123',
        'role': 'user',
        'name': 'Regular User'
      },
      <String, dynamic>{
        'email': 'manager@angrogo.com',
        'password': 'manager123',
        'role': 'manager',
        'name': 'Manager'
      },
      <String, dynamic>{
        'email': 'test@angrogo.com',
        'password': 'test123',
        'role': 'tester',
        'name': 'Test User'
      },
      <String, dynamic>{
        'email': 'demo@angrogo.com',
        'password': 'demo123',
        'role': 'demo',
        'name': 'Demo User'
      }
    ];

    print(
        '🔍 DEBUG: _getFallbackCredentials returning ${credentials.length} credentials');
    print('🔍 DEBUG: Credentials list type: ${credentials.runtimeType}');
    print(
        '🔍 DEBUG: Credentials list first element type: ${credentials.first.runtimeType}');

    return credentials;
  }

  /// Verifică dacă o combinație email/parolă este validă
  static Future<bool> isValidCredentials(String email, String password) async {
    final credentials = await loadCredentials();
    return credentials.any((credential) =>
        credential['email'] == email && credential['password'] == password);
  }

  /// Returnează rolul pentru o combinație email/parolă validă
  static Future<String?> getRole(String email, String password) async {
    final credentials = await loadCredentials();
    final credential = credentials.firstWhere(
      (credential) =>
          credential['email'] == email && credential['password'] == password,
      orElse: () => <String, dynamic>{},
    );
    return credential['role'];
  }

  /// Returnează numele pentru o combinație email/parolă validă
  static Future<String?> getName(String email, String password) async {
    final credentials = await loadCredentials();
    final credential = credentials.firstWhere(
      (credential) =>
          credential['email'] == email && credential['password'] == password,
      orElse: () => <String, dynamic>{},
    );
    return credential['name'];
  }

  /// Returnează toate email-urile disponibile
  static Future<List<String>> getAvailableEmails() async {
    print('🔍 DEBUG: getAvailableEmails called');
    final credentials = await loadCredentials();
    print('🔍 DEBUG: Credentials loaded: ${credentials.length} items');
    print('🔍 DEBUG: First credential: ${credentials.first}');
    print('🔍 DEBUG: Credentials type: ${credentials.runtimeType}');
    print('🔍 DEBUG: Credentials list type: ${credentials.runtimeType}');
    print(
        '🔍 DEBUG: Credentials list first element type: ${credentials.first.runtimeType}');

    final List<String> emails = [];

    for (int i = 0; i < credentials.length; i++) {
      final credential = credentials[i];
      print('🔍 DEBUG: Processing credential $i: $credential');
      print('🔍 DEBUG: Credential type: ${credential.runtimeType}');
      print('🔍 DEBUG: Credential keys: ${credential.keys.toList()}');
      print(
          '🔍 DEBUG: Credential email key exists: ${credential.containsKey('email')}');

      final email = credential['email'];
      print('🔍 DEBUG: Email from credential $i: $email');
      print('🔍 DEBUG: Email type: ${email.runtimeType}');
      print('🔍 DEBUG: Email is null: ${email == null}');
      print('🔍 DEBUG: Email is String: ${email is String}');
      print('🔍 DEBUG: Email is not null: ${email != null}');

      if (email != null) {
        final emailString = email.toString();
        print('🔍 DEBUG: Email string from credential $i: $emailString');
        emails.add(emailString);
      } else {
        print('🔍 DEBUG: Skipping null email from credential $i');
      }
    }

    print('🔍 DEBUG: Final emails list: $emails');
    print('🔍 DEBUG: Final emails type: ${emails.runtimeType}');

    return emails;
  }

  /// Returnează toate rolurile disponibile
  static Future<List<String>> getAvailableRoles() async {
    final credentials = await loadCredentials();
    return credentials
        .map((credential) => credential['role'])
        .where((role) => role != null)
        .map((role) => role.toString())
        .toList();
  }

  /// Șterge cache-ul pentru a forța reîncărcarea
  static void clearCache() {
    _cachedCredentials = null;
  }

  /// Inițializează fișierul de credențiale cu credențialele hardcodate
  static Future<bool> initializeCredentialsFile() async {
    try {
      print('🔍 DEBUG: initializeCredentialsFile called');

      // Obținem credențialele hardcodate
      final fallbackCredentials = _getFallbackCredentials();

      // Salvăm în fișier
      final success = await _saveCredentialsToFile(fallbackCredentials);

      if (success) {
        print('🔍 DEBUG: Initial credentials file created successfully');
        // Actualizăm și cache-ul
        _cachedCredentials = fallbackCredentials;
      }

      return success;
    } catch (e) {
      print('🔍 DEBUG: Error initializing credentials file: $e');
      return false;
    }
  }

  /// Salvează credențialele în fișier JSON
  static Future<bool> _saveCredentialsToFile(
      List<Map<String, dynamic>> credentials) async {
    try {
      print('🔍 DEBUG: _saveCredentialsToFile called');

      // Obținem directorul pentru documente
      final directory = await getApplicationDocumentsDirectory();
      final file = File('${directory.path}/credentials.json');

      print('🔍 DEBUG: Saving to file: ${file.path}');

      // Convertim credențialele în JSON
      final jsonString = jsonEncode(credentials);

      // Scrim în fișier
      await file.writeAsString(jsonString);

      print('🔍 DEBUG: Credentials saved to file successfully');
      return true;
    } catch (e) {
      print('🔍 DEBUG: Error saving credentials to file: $e');
      return false;
    }
  }

  /// Încarcă credențialele din fișier JSON
  static Future<List<Map<String, dynamic>>> _loadCredentialsFromFile() async {
    try {
      print('🔍 DEBUG: _loadCredentialsFromFile called');

      // Obținem directorul pentru documente
      final directory = await getApplicationDocumentsDirectory();
      final file = File('${directory.path}/credentials.json');

      print('🔍 DEBUG: Loading from file: ${file.path}');

      // Verificăm dacă fișierul există
      if (!await file.exists()) {
        print('🔍 DEBUG: Credentials file does not exist, initializing...');
        // Inițializăm fișierul cu credențialele hardcodate
        await initializeCredentialsFile();
        return _cachedCredentials ?? _getFallbackCredentials();
      }

      // Citim din fișier
      final jsonString = await file.readAsString();
      final credentials = List<Map<String, dynamic>>.from(
          jsonDecode(jsonString).map((x) => Map<String, dynamic>.from(x)));

      print(
          '🔍 DEBUG: Credentials loaded from file: ${credentials.length} items');
      return credentials;
    } catch (e) {
      print('🔍 DEBUG: Error loading credentials from file: $e');
      return _getFallbackCredentials();
    }
  }

  /// Actualizează parola pentru un utilizator specific
  static Future<bool> updatePassword(String email, String newPassword) async {
    try {
      print('🔍 DEBUG: updatePassword called for email: "$email"');

      // Încărcăm credențialele
      final credentials = await loadCredentials();

      // Găsim indexul utilizatorului
      final userIndex = credentials.indexWhere(
        (credential) => credential['email'] == email,
      );

      if (userIndex == -1) {
        print('🔍 DEBUG: User not found for email: "$email"');
        return false;
      }

      print('🔍 DEBUG: User found at index: $userIndex');
      print('🔍 DEBUG: Old password: "${credentials[userIndex]['password']}"');

      // Actualizăm parola
      credentials[userIndex]['password'] = newPassword;

      print(
          '🔍 DEBUG: New password set: "${credentials[userIndex]['password']}"');

      // Actualizăm cache-ul
      _cachedCredentials = credentials;

      print('🔍 DEBUG: Cache updated successfully');

      // Salvăm credențialele actualizate în fișier
      final saveSuccess = await _saveCredentialsToFile(credentials);
      if (saveSuccess) {
        print('🔍 DEBUG: Credentials saved to file successfully');
      } else {
        print('🔍 DEBUG: Warning: Could not save credentials to file');
      }

      return true;
    } catch (e) {
      print('🔍 DEBUG: Error updating password: $e');
      return false;
    }
  }

  /// Verifică dacă o parolă nouă este validă
  static bool isPasswordValid(String password) {
    // Parola trebuie să aibă cel puțin 6 caractere
    if (password.length < 6) {
      return false;
    }

    // Parola nu poate fi goală
    if (password.trim().isEmpty) {
      return false;
    }

    return true;
  }
}
