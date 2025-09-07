import 'package:angrogo_dash/core/theme/app_pallete.dart';
import 'package:angrogo_dash/features/auth/prezentation/widgets/auth_field.dart';
import 'package:angrogo_dash/features/auth/prezentation/widgets/auth_gradient_button.dart';
import 'package:angrogo_dash/features/auth/prezentation/widgets/change_password_dialog.dart';
import 'package:angrogo_dash/core/routes/app_routes.dart';
import 'package:angrogo_dash/core/widgets/smart_refresh_wrapper.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:data/data.dart';
import 'package:flutter/foundation.dart';
import 'package:angrogo_dash/core/controllers/user_controller.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final formKey = GlobalKey<FormState>();
  final authRepository = AuthRepositoryImpl();

  bool isLoading = false;
  bool isEmailValid = false;
  bool isEmailChecking = false;
  String emailValidationMessage = '';

  @override
  void initState() {
    super.initState();
    // Adăugăm listener pentru email
    emailController.addListener(_onEmailChanged);
  }

  @override
  void dispose() {
    emailController.removeListener(_onEmailChanged);
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  void _onEmailChanged() {
    if (emailController.text.isNotEmpty) {
      checkEmailExists(emailController.text);
    } else {
      setState(() {
        isEmailValid = false;
        isEmailChecking = false;
        emailValidationMessage = '';
      });
    }
  }

  // Validare email
  String? validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return 'Email-ul este obligatoriu';
    }

    final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    if (!emailRegex.hasMatch(value)) {
      return 'Format email invalid';
    }

    // Verifică dacă email-ul este valid (existent în sistem)
    if (!isEmailValid && emailValidationMessage.isNotEmpty) {
      return emailValidationMessage;
    }

    return null;
  }

  // Verificare dacă email-ul există
  Future<void> checkEmailExists(String email) async {
    if (kDebugMode) {
      print('🔍 DEBUG: checkEmailExists called with email: "$email"');
    }

    setState(() {
      isEmailChecking = true;
      emailValidationMessage = '';
    });

    try {
      if (kDebugMode) {
        print('🔍 DEBUG: Calling CredentialsLoader.getAvailableEmails()');
      }

      final availableEmails = await CredentialsLoader.getAvailableEmails();

      if (kDebugMode) {
        print('🔍 DEBUG: Available emails: $availableEmails');
      }

      final emailExists = availableEmails.contains(email.trim());

      if (kDebugMode) {
        print('🔍 DEBUG: Email "$email" exists: $emailExists');
      }

      setState(() {
        isEmailValid = emailExists;
        isEmailChecking = false;
        emailValidationMessage = emailExists
            ? 'Email valid'
            : 'Email-ul nu este înregistrat';
      });

      if (kDebugMode) {
        print(
          '🔍 DEBUG: State updated - isEmailValid: $isEmailValid, emailValidationMessage: "$emailValidationMessage"',
        );
      }
    } catch (e) {
      if (kDebugMode) {
        print('🔍 DEBUG: Error in checkEmailExists: $e');
      }
      setState(() {
        isEmailValid = false;
        isEmailChecking = false;
        emailValidationMessage = 'Eroare la verificarea email-ului';
      });
    }
  }

  // Login utilizator
  Future<void> loginUser() async {
    // Debug logging pentru a vedea ce se întâmplă
    if (kDebugMode) {
      print('🔍 DEBUG: loginUser called');
      print('🔍 DEBUG: Email: "${emailController.text.trim()}"');
      print('🔍 DEBUG: Password: "${passwordController.text}"');
      print('🔍 DEBUG: isEmailValid: $isEmailValid');
    }

    // Validăm formularul
    if (!formKey.currentState!.validate()) {
      if (kDebugMode) {
        print('🔍 DEBUG: Form validation failed');
      }
      return;
    }

    // Verifică dacă email-ul este valid (existent în sistem)
    if (!isEmailValid) {
      if (kDebugMode) {
        print('🔍 DEBUG: Email validation failed');
      }
      Get.snackbar(
        'Eroare',
        'Te rog să introduci un email valid și să verifici că există în sistem',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: AppPallete.errorColor,
        colorText: AppPallete.whiteColor,
      );
      return;
    }

    setState(() {
      isLoading = true;
    });

    try {
      if (kDebugMode) {
        print('🔍 DEBUG: Calling authRepository.LogInWithEmailPassword');
      }

      final result = await authRepository.LogInWithEmailPassword(
        email: emailController.text.trim(),
        password: passwordController.text,
      );

      if (kDebugMode) {
        print(
          '🔍 DEBUG: authRepository.LogInWithEmailPassword result: $result',
        );
      }

      result.fold(
        (failure) {
          if (kDebugMode) {
            print('🔍 DEBUG: Login failed with failure: ${failure.message}');
          }
          Get.snackbar(
            'Eroare la Login',
            failure.message,
            snackPosition: SnackPosition.BOTTOM,
            backgroundColor: AppPallete.errorColor,
            colorText: AppPallete.whiteColor,
          );
        },
        (success) async {
          if (kDebugMode) {
            print('🔍 DEBUG: Login successful with message: $success');
          }

          Get.snackbar(
            'Login Succes!',
            success,
            snackPosition: SnackPosition.BOTTOM,
            backgroundColor: AppPallete.successColor,
            colorText: AppPallete.whiteColor,
          );

          // Obținem informațiile despre utilizator
          try {
            if (kDebugMode) {
              print('🔍 DEBUG: Trying to get user info from CredentialsLoader');
            }

            final userName = await CredentialsLoader.getName(
              emailController.text.trim(),
              passwordController.text,
            );
            final userRole = await CredentialsLoader.getRole(
              emailController.text.trim(),
              passwordController.text,
            );

            if (kDebugMode) {
              print(
                '🔍 DEBUG: CredentialsLoader returned: userName="$userName", userRole="$userRole"',
              );
            }

            // Setăm informațiile despre utilizator în UserController
            final userController = Get.find<UserController>();
            userController.setUserInfo(userName ?? 'User', userRole ?? 'user');

            if (kDebugMode) {
              print(
                '🔍 DEBUG: User info set in UserController, showing change password dialog',
              );
            }

            // Afișăm dialogul de schimbare a parolei
            if (mounted) {
              _showChangePasswordDialog();
            }
          } catch (e) {
            if (kDebugMode) {
              print('🔍 DEBUG: Error getting user info: $e');
            }

            // Fallback dacă nu putem obține informațiile despre utilizator
            if (mounted) {
              if (kDebugMode) {
                print(
                  '🔍 DEBUG: Using fallback values: userName="User", userRole="user"',
                );
              }

              // Setăm informațiile fallback în UserController
              final userController = Get.find<UserController>();
              userController.setUserInfo('User', 'user');

              // Afișăm dialogul de schimbare a parolei
              if (mounted) {
                _showChangePasswordDialog();
              }
            }
          }
        },
      );
    } catch (e) {
      if (kDebugMode) {
        print('🔍 DEBUG: Unexpected error in loginUser: $e');
      }
      Get.snackbar(
        'Eroare',
        'A apărut o eroare neașteptată',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: AppPallete.errorColor,
        colorText: AppPallete.whiteColor,
      );
    } finally {
      if (mounted) {
        setState(() {
          isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppPallete.backgroundColor,
      body: SmartRefreshWrapper(
        onRefresh: () async {
          // Refresh pentru pagina de login
          await _refreshLoginPage();
        },
        child: Container(
          color: AppPallete.backgroundColor,
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(18.0),
              child: Form(
                key: formKey,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // Logo sau titlu
                    Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [AppPallete.gradient1, AppPallete.gradient2],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Icon(
                        Icons.dashboard_customize,
                        size: 80,
                        color: AppPallete.whiteColor,
                      ),
                    ),
                    const SizedBox(height: 40),
                    // Titlu
                    const Text(
                      'AngroGo Dashboard',
                      style: TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                        color: AppPallete.whiteColor,
                      ),
                    ),

                    const SizedBox(height: 8),

                    const Text(
                      'Conectează-te la contul tău',
                      style: TextStyle(
                        fontSize: 16,
                        color: AppPallete.greyColor,
                      ),
                    ),

                    const SizedBox(height: 40),

                    // Câmp email
                    AuthField(
                      controller: emailController,
                      hintText: 'Email',
                      keyboardType: TextInputType.emailAddress,
                      textInputAction: TextInputAction.next,
                      validator: validateEmail,
                      isEmailField: true,
                      onEmailChanged: checkEmailExists,
                      isEmailValid: isEmailValid,
                      isEmailChecking: isEmailChecking,
                      emailValidationMessage: emailValidationMessage,
                      onFieldSubmitted: (value) {
                        // Doar dacă email-ul este valid, permitem navigarea la câmpul cu parola
                        if (isEmailValid) {
                          FocusScope.of(context).nextFocus();
                        } else {
                          // Dacă email-ul nu este valid, afișăm un mesaj și rămânem pe câmpul cu email
                          Get.snackbar(
                            'Email Invalid',
                            'Te rog să introduci un email valid înainte să continui',
                            snackPosition: SnackPosition.BOTTOM,
                            backgroundColor: AppPallete.warningColor,
                            colorText: AppPallete.whiteColor,
                            duration: const Duration(seconds: 2),
                          );
                        }
                      },
                    ),

                    const SizedBox(height: 20),

                    // Câmp parolă
                    AuthField(
                      controller: passwordController,
                      hintText: 'Parolă',
                      isObscureText: true,
                      textInputAction: TextInputAction.done,
                      onFieldSubmitted: (value) {
                        // Dacă email-ul este valid, permitem login-ul
                        if (isEmailValid) {
                          loginUser();
                        } else {
                          // Dacă email-ul nu este valid, afișăm un mesaj
                          Get.snackbar(
                            'Email Invalid',
                            'Te rog să introduci un email valid înainte să te conectezi',
                            snackPosition: SnackPosition.BOTTOM,
                            backgroundColor: AppPallete.warningColor,
                            colorText: AppPallete.whiteColor,
                            duration: const Duration(seconds: 2),
                          );
                        }
                      },
                    ),

                    const SizedBox(height: 30),

                    // Buton login
                    AuthGradientButton(
                      onPressed: isLoading || !isEmailValid ? null : loginUser,
                      isLoading: isLoading,
                    ),

                    const SizedBox(height: 20),

                    // Text informativ
                    const Text(
                      'Trage în jos pentru a actualiza pagina',
                      style: TextStyle(
                        fontSize: 12,
                        color: AppPallete.greyColor,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  // Metodă pentru refresh-ul paginii de login
  Future<void> _refreshLoginPage() async {
    try {
      // Simulăm refresh-ul
      await Future.delayed(const Duration(milliseconds: 800));

      // Resetăm starea
      setState(() {
        isEmailValid = false;
        isEmailChecking = false;
        emailValidationMessage = '';
      });

      // Afișăm mesaj de succes
      Get.snackbar(
        'Pagina Actualizată!',
        'Login page a fost actualizat',
        snackPosition: SnackPosition.BOTTOM,
        duration: const Duration(seconds: 2),
        backgroundColor: AppPallete.successColor,
        colorText: AppPallete.whiteColor,
      );
    } catch (e) {
      // Afișăm mesaj de eroare
      Get.snackbar(
        'Eroare la Actualizare',
        'Nu s-a putut actualiza pagina',
        snackPosition: SnackPosition.BOTTOM,
        duration: const Duration(seconds: 3),
        backgroundColor: AppPallete.errorColor,
        colorText: AppPallete.whiteColor,
      );
    }
  }

  // Metodă pentru afișarea dialogului de schimbare a parolei
  void _showChangePasswordDialog() {
    if (mounted) {
      Get.dialog(
        ChangePasswordDialog(
          userEmail: emailController.text.trim(),
          currentPassword: passwordController.text,
          onPasswordChanged: () {
            if (kDebugMode) {
              print('🔍 DEBUG: onPasswordChanged callback called');
            }
            // Callback-ul este apelat atât pentru schimbarea parolei cât și pentru "Mai târziu"
            // Navigăm la home în ambele cazuri
            if (kDebugMode) {
              print('🔍 DEBUG: Calling AppRoutes.goToHome()');
            }
            AppRoutes.goToHome();
          },
        ),
      );
    }
  }
}
