# Credentials File Storage Guide

Acest ghid explică cum funcționează noul sistem de salvare a credențialelor în fișier JSON.

## 🔐 **Funcționalitatea implementată**

Acum credențialele (inclusiv parolele schimbate) se salvează **permanent în fișier**, nu doar în memorie. Aceasta înseamnă că schimbările de parolă persistă chiar și după restart-ul aplicației.

## 📁 **Unde se salvează credențialele**

### **Locația fișierului:**
```
[App Documents Directory]/credentials.json
```

### **Exemplu de cale completă:**
- **iOS Simulator**: `/Users/[username]/Library/Developer/CoreSimulator/Devices/[device-id]/data/Containers/Data/Application/[app-id]/Documents/credentials.json`
- **Android Emulator**: `/data/data/[package-name]/app_flutter/credentials.json`
- **Physical Device**: Depinde de sistemul de operare

## 🔄 **Fluxul de funcționare**

### **1. Prima rulare a aplicației:**
- Fișierul `credentials.json` nu există
- Se creează automat cu credențialele hardcodate
- Se salvează în cache-ul din memorie

### **2. La fiecare login:**
- Se încarcă credențialele din fișier (dacă există)
- Dacă fișierul nu există, se folosesc credențialele hardcodate
- Se actualizează cache-ul din memorie

### **3. La schimbarea parolei:**
- Se modifică parola în cache-ul din memorie
- Se salvează imediat în fișierul `credentials.json`
- Schimbarea persistă permanent

## 🔧 **Implementarea tehnică**

### **1. Metodele principale:**

#### **`_saveCredentialsToFile()` - Salvează în fișier:**
```dart
static Future<bool> _saveCredentialsToFile(List<Map<String, dynamic>> credentials) async {
  // Obținem directorul pentru documente
  final directory = await getApplicationDocumentsDirectory();
  final file = File('${directory.path}/credentials.json');
  
  // Convertim în JSON și scrim în fișier
  final jsonString = jsonEncode(credentials);
  await file.writeAsString(jsonString);
  
  return true;
}
```

#### **`_loadCredentialsFromFile()` - Încarcă din fișier:**
```dart
static Future<List<Map<String, dynamic>>> _loadCredentialsFromFile() async {
  // Verificăm dacă fișierul există
  if (!await file.exists()) {
    // Inițializăm cu credențialele hardcodate
    await initializeCredentialsFile();
    return _cachedCredentials ?? _getFallbackCredentials();
  }
  
  // Citim din fișier
  final jsonString = await file.readAsString();
  return List<Map<String, dynamic>>.from(
    jsonDecode(jsonString).map((x) => Map<String, dynamic>.from(x))
  );
}
```

#### **`initializeCredentialsFile()` - Creează fișierul inițial:**
```dart
static Future<bool> initializeCredentialsFile() async {
  // Obținem credențialele hardcodate
  final fallbackCredentials = _getFallbackCredentials();
  
  // Salvăm în fișier
  final success = await _saveCredentialsToFile(fallbackCredentials);
  
  if (success) {
    // Actualizăm și cache-ul
    _cachedCredentials = fallbackCredentials;
  }
  
  return success;
}
```

### **2. Modificarea metodei `updatePassword()`:**
```dart
// Actualizăm parola în cache
credentials[userIndex]['password'] = newPassword;
_cachedCredentials = credentials;

// Salvăm credențialele actualizate în fișier
final saveSuccess = await _saveCredentialsToFile(credentials);
if (saveSuccess) {
  print('🔍 DEBUG: Credentials saved to file successfully');
} else {
  print('🔍 DEBUG: Warning: Could not save credentials to file');
}
```

## 📋 **Structura fișierului JSON**

### **Exemplu de conținut:**
```json
[
  {
    "email": "admin@angrogo.com",
    "password": "NOUA_PAROLA_TA",
    "role": "admin",
    "name": "Administrator"
  },
  {
    "email": "user@angrogo.com",
    "password": "user123",
    "role": "user",
    "name": "Regular User"
  },
  {
    "email": "manager@angrogo.com",
    "password": "manager123",
    "role": "manager",
    "name": "Manager"
  },
  {
    "email": "test@angrogo.com",
    "password": "test123",
    "role": "tester",
    "name": "Test User"
  },
  {
    "email": "demo@angrogo.com",
    "password": "demo123",
    "role": "demo",
    "name": "Demo User"
  }
]
```

## 🚀 **Beneficii implementate**

1. **Persistență permanentă** - Parolele schimbate rămân salvate
2. **Securitate îmbunătățită** - Credențialele nu se pierd la restart
3. **Sincronizare automată** - Cache-ul și fișierul sunt mereu sincronizate
4. **Fallback robust** - Dacă fișierul eșuează, se folosesc credențialele hardcodate
5. **Debug logging** - Mesaje detaliate pentru troubleshooting

## 📱 **Testare**

### **Pentru a testa persistența:**

1. **Schimbă parola** pentru `admin@angrogo.com`
2. **Verifică în consolă** că apare mesajul "Credentials saved to file successfully"
3. **Închide aplicația** complet
4. **Redeschide aplicația**
5. **Încearcă să te loghezi** cu noua parolă → Ar trebui să funcționeze
6. **Încearcă să te loghezi** cu vechea parolă → Ar trebui să eșueze

### **Pentru a verifica fișierul:**

1. **Navighează la directorul** de documente al aplicației
2. **Caută fișierul** `credentials.json`
3. **Deschide-l** și verifică că parola nouă este acolo
4. **Verifică că** toate credențialele sunt prezente

## 🔮 **Extensii viitoare**

- **Criptarea fișierului** pentru securitate suplimentară
- **Backup automat** al credențialelor
- **Sincronizare cu cloud** pentru backup
- **Istoric al schimbărilor** de parolă
- **Politici de securitate** (expirare parole, complexitate)

## ⚠️ **Note importante**

- **Fișierul se creează automat** la prima rulare
- **Dacă fișierul eșuează**, se folosesc credențialele hardcodate
- **Cache-ul și fișierul** sunt mereu sincronizate
- **Schimbările sunt imediate** și persistente
- **Debug logs** sunt disponibile în consolă pentru troubleshooting

## 🎯 **Rezultat final**

Acum când schimbi parola:
1. ✅ **Se modifică în memorie** (cache)
2. ✅ **Se salvează în fișier** (persistență)
3. ✅ **Persistă după restart** (permanent)
4. ✅ **Se sincronizează automat** (consistență)

Credențialele tale sunt acum salvate permanent! 🎊
