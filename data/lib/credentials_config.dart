/// Configurația pentru credențialele de autentificare
class CredentialsConfig {
  /// Credențialele predefinite pentru autentificare
  static const Map<String, Map<String, String>> predefinedCredentials = {
    'admin@angrogo.com': {
      'password': 'password123',
      'role': 'admin',
      'name': 'Administrator',
      'permissions': 'full_access',
    },
    'user@angrogo.com': {
      'password': 'user123',
      'role': 'user',
      'name': 'Regular User',
      'permissions': 'basic_access',
    },
    'manager@angrogo.com': {
      'password': 'manager123',
      'role': 'manager',
      'name': 'Manager',
      'permissions': 'management_access',
    },
    'test@angrogo.com': {
      'password': 'test123',
      'role': 'tester',
      'name': 'Test User',
      'permissions': 'test_access',
    },
    'demo@angrogo.com': {
      'password': 'demo123',
      'role': 'demo',
      'name': 'Demo User',
      'permissions': 'demo_access',
    },
  };

  /// Verifică dacă o combinație email/parolă este validă
  static bool isValidCredentials(String email, String password) {
    final credential = predefinedCredentials[email];
    return credential != null && credential['password'] == password;
  }

  /// Returnează rolul pentru o combinație email/parolă validă
  static String? getRole(String email, String password) {
    if (isValidCredentials(email, password)) {
      return predefinedCredentials[email]!['role'];
    }
    return null;
  }

  /// Returnează numele pentru o combinație email/parolă validă
  static String? getName(String email, String password) {
    if (isValidCredentials(email, password)) {
      return predefinedCredentials[email]!['name'];
    }
    return null;
  }

  /// Returnează permisiunile pentru o combinație email/parolă validă
  static String? getPermissions(String email, String password) {
    if (isValidCredentials(email, password)) {
      return predefinedCredentials[email]!['permissions'];
    }
    return null;
  }

  /// Returnează toate email-urile disponibile
  static List<String> get availableEmails => predefinedCredentials.keys.toList();

  /// Returnează toate rolurile disponibile
  static List<String> get availableRoles => predefinedCredentials.values
      .map((credential) => credential['role']!)
      .toSet()
      .toList();

  /// Adaugă o nouă credențială (pentru dezvoltare/testare)
  static void addCredential(String email, String password, String role, String name, String permissions) {
    // În producție, această metodă ar trebui să fie securizată
    predefinedCredentials[email] = {
      'password': password,
      'role': role,
      'name': name,
      'permissions': permissions,
    };
  }

  /// Șterge o credențială (pentru dezvoltare/testare)
  static void removeCredential(String email) {
    // În producție, această metodă ar trebui să fie securizată
    predefinedCredentials.remove(email);
  }
} 