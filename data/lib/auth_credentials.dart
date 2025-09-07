class AuthCredentials {
  static const List<Map<String, String>> _credentials = [
    {
      'email': 'admin@angrogo.com',
      'password': 'password123',
      'role': 'admin',
    },
    {
      'email': 'user@angrogo.com',
      'password': 'user123',
      'role': 'user',
    },
    {
      'email': 'manager@angrogo.com',
      'password': 'manager123',
      'role': 'manager',
    },
    {
      'email': 'test@angrogo.com',
      'password': 'test123',
      'role': 'tester',
    },
    {
      'email': 'demo@angrogo.com',
      'password': 'demo123',
      'role': 'demo'
    }
  ];

  /// Returnează toate credențialele disponibile
  static List<Map<String, String>> get allCredentials => _credentials;

  /// Verifică dacă o combinație email/parolă este validă
  static bool isValidCredentials(String email, String password) {
    return _credentials.any((credential) =>
        credential['email'] == email && credential['password'] == password);
  }

  /// Returnează rolul pentru o combinație email/parolă validă
  static String? getRole(String email, String password) {
    final credential = _credentials.firstWhere(
      (credential) =>
          credential['email'] == email && credential['password'] == password,
      orElse: () => <String, String>{},
    );
    return credential['role'];
  }

  /// Returnează toate email-urile disponibile
  static List<String> get availableEmails =>
      _credentials.map((credential) => credential['email']!).toList();

  /// Returnează toate rolurile disponibile
  static List<String> get availableRoles =>
      _credentials.map((credential) => credential['role']!).toList();
} 