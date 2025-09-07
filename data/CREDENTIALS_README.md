# Sistem de Credențiale pentru Autentificare

Acest sistem oferă multiple modalități de a gestiona credențialele de autentificare pentru aplicația AngroGo Dash.

## 📁 Structura Fișierelor

### 1. `credentials.json` (Recomandat pentru producție)
- **Locație**: `data/assets/credentials.json`
- **Avantaje**: Ușor de modificat fără să recompilezi aplicația
- **Utilizare**: Modifică direct în fișierul JSON

### 2. `credentials_config.dart` (Pentru dezvoltare)
- **Locație**: `data/lib/credentials_config.dart`
- **Avantaje**: Acces rapid din cod, tipizare sigură
- **Utilizare**: Modifică în cod și recompilează

### 3. `auth_credentials.dart` (Legacy)
- **Locație**: `data/lib/auth_credentials.dart`
- **Avantaje**: Implementare simplă
- **Utilizare**: Pentru compatibilitate

## 🔐 Credențiale Predefinite

| Email                | Parolă | Rol | Nume | Permisiuni |
|----------------------|--------|-----|------|------------|
| `admin@angrogo.com`  | `password123` | admin | Administrator | full_access |
| `user@example.com`   | `user123` | user | Regular User | basic_access |
| `manager@example.com` | `manager123` | manager | Manager | management_access |
| `test@example.com`   | `test123` | tester | Test User | test_access |
| `demo@example.com`   | `demo123` | demo | Demo User | demo_access |

## 🛠️ Cum să Modifici Credențialele

### Opțiunea 1: Modificare în JSON (Recomandat)

Editează `data/assets/credentials.json`:

```json
{
  "credentials": [
    {
      "email": "your-email@example.com",
      "password": "your-password",
      "role": "your-role",
      "name": "Your Name"
    }
  ]
}
```

### Opțiunea 2: Modificare în Cod

Editează `data/lib/credentials_config.dart`:

```dart
static const Map<String, Map<String, String>> predefinedCredentials = {
  'your-email@example.com': {
    'password': 'your-password',
    'role': 'your-role',
    'name': 'Your Name',
    'permissions': 'your-permissions',
  },
};
```

## 🚀 Adăugare Credențiale Dinamic

```dart
// Adaugă o nouă credențială
CredentialsConfig.addCredential(
  'new@example.com',
  'newpassword',
  'newrole',
  'New User',
  'new_permissions'
);

// Șterge o credențială
CredentialsConfig.removeCredential('old@example.com');
```

## 🔍 Verificare Credențiale

```dart
// Verifică dacă sunt valide
bool isValid = await CredentialsLoader.isValidCredentials(email, password);

// Obține rolul
String? role = await CredentialsLoader.getRole(email, password);

// Obține numele
String? name = await CredentialsLoader.getName(email, password);
```

## ⚠️ Securitate

- **Nu comita** credențiale reale în Git
- Folosește variabile de mediu pentru producție
- Criptează parolele în producție
- Limitează accesul la fișierele de credențiale

## 🧪 Testare

Pentru a testa sistemul:

1. Folosește credențialele predefinite
2. Verifică mesajele de eroare pentru credențiale invalide
3. Testează validarea email-ului
4. Verifică mesajele de succes cu numele utilizatorului

## 📱 Utilizare în UI

```dart
// În pagina de login
AuthField(
  hintText: 'Email',
  controller: emailController,
  keyboardType: TextInputType.emailAddress,
  validator: validateEmail,
),
```

Sistemul va afișa automat mesajele de eroare și succes în funcție de credențialele introduse. 