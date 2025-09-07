import 'package:angrogo_dash/core/theme/theme.dart';
import 'package:angrogo_dash/core/routes/app_routes.dart';
import 'package:angrogo_dash/core/controllers/user_controller.dart';
import 'package:angrogo_dash/features/auth/prezentation/pages/login.dart';
import 'package:common/secrets/app_secrets.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Supabase.initialize(
    url: AppSecrets.baseUrl,
    anonKey: AppSecrets.apiKey,
  );

  // Inițializăm UserController pentru a verifica starea de login
  Get.put(UserController(), permanent: true);

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'AngroGo',
      theme: AppTheme.darkThemeMode,
      initialRoute: AppRoutes.login,
      getPages: AppRoutes.getPages,
      // Verificăm starea de login la pornirea aplicației
      home: FutureBuilder(
        future: _checkLoginState(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Scaffold(
              body: Center(child: CircularProgressIndicator()),
            );
          }

          // Dacă userul este logat, navigăm la home page
          if (snapshot.data == true) {
            WidgetsBinding.instance.addPostFrameCallback((_) {
              AppRoutes.goToHome();
            });
            return const Scaffold(
              body: Center(child: CircularProgressIndicator()),
            );
          }

          // Dacă userul nu este logat, afișăm LoginPage
          return const LoginPage();
        },
      ),
    );
  }

  // Verifică starea de login
  Future<bool> _checkLoginState() async {
    try {
      final userController = Get.find<UserController>();
      // Așteptăm să se încarce starea salvată
      await Future.delayed(const Duration(milliseconds: 100));
      return userController
          .isSessionValid; // Verificăm dacă sesiunea este validă
    } catch (e) {
      return false;
    }
  }
}
