# Home Feature Module

Acest modul conține toate paginile home pentru diferitele roluri de utilizator, organizate în foldere separate cu controlerele specifice.

## 📁 Structura de foldere

```
lib/features/home/
├── index.dart                          # Export principal pentru modul
├── presentation/
│   ├── admin_home/                     # Pagina pentru administratori
│   │   ├── index.dart                  # Export pentru admin_home
│   │   ├── admin_home_page.dart        # Pagina principală
│   │   └── controllers/
│   │       └── admin_home_controller.dart
│   ├── manager_home/                   # Pagina pentru manageri
│   │   ├── index.dart                  # Export pentru manager_home
│   │   ├── manager_home_page.dart      # Pagina principală
│   │   └── controllers/
│   │       └── manager_home_controller.dart
│   ├── user_home/                      # Pagina pentru utilizatori
│   │   ├── index.dart                  # Export pentru user_home
│   │   ├── user_home_page.dart         # Pagina principală
│   │   └── controllers/
│   │       └── user_home_controller.dart
│   ├── tester_home/                    # Pagina pentru testeri
│   │   ├── index.dart                  # Export pentru tester_home
│   │   ├── tester_home_page.dart       # Pagina principală
│   │   └── controllers/
│   │       └── tester_home_controller.dart
│   └── demo_home/                      # Pagina pentru demo
│       ├── index.dart                  # Export pentru demo_home
│       ├── demo_home_page.dart         # Pagina principală
│       └── controllers/
│           └── demo_home_controller.dart
```

## 🎯 Utilizare

### Import pentru o pagină specifică:
```dart
import 'package:angrogo_dash/features/home/presentation/admin_home/admin_home_page.dart';
```

### Import pentru întregul modul:
```dart
import 'package:angrogo_dash/features/home/index.dart';
```

### Import pentru un controller specific:
```dart
import 'package:angrogo_dash/features/home/presentation/admin_home/controllers/admin_home_controller.dart';
```

## 🔧 Controlere

Fiecare pagină home are propriul controller cu funcționalități specifice rolului:

- **AdminHomeController**: Gestionare utilizatori, analytics, setări sistem, securitate
- **ManagerHomeController**: Gestionare echipă, overview proiecte, performanță, setări
- **UserHomeController**: Sarcini personale, proiecte, calendar, mesaje
- **TesterHomeController**: Rapoarte bug-uri, cazuri de test, rezultate, setări
- **DemoHomeController**: Explorare aplicație, tur ghidat, ajutor, feedback

## 🚀 Navigare

Navigarea se face automat în funcție de rolul utilizatorului prin `AppRoutes.goToHome()`:

```dart
// Navigare automată bazată pe rol
AppRoutes.goToHome();

// Navigare manuală
Get.offAllNamed(AppRoutes.adminHome);
Get.offAllNamed(AppRoutes.managerHome);
Get.offAllNamed(AppRoutes.userHome);
Get.offAllNamed(AppRoutes.testerHome);
Get.offAllNamed(AppRoutes.demoHome);
```

## 📱 Credențiale de test

- `admin@angrogo.com` / `password123` → AdminHomePage
- `manager@angrogo.com` / `manager123` → ManagerHomePage
- `user@angrogo.com` / `user123` → UserHomePage
- `test@angrogo.com` / `test123` → TesterHomePage
- `demo@angrogo.com` / `demo123` → DemoHomePage
