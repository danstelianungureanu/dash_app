import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:angrogo_dash/core/theme/app_pallete.dart';
import 'package:angrogo_dash/core/controllers/user_controller.dart';
import 'package:data/data.dart';

class ChangePasswordDialog extends StatefulWidget {
  final String userEmail;
  final String currentPassword;
  final VoidCallback? onPasswordChanged;

  const ChangePasswordDialog({
    super.key,
    required this.userEmail,
    required this.currentPassword,
    this.onPasswordChanged,
  });

  @override
  State<ChangePasswordDialog> createState() => _ChangePasswordDialogState();
}

class _ChangePasswordDialogState extends State<ChangePasswordDialog> {
  final currentPasswordController = TextEditingController();
  final newPasswordController = TextEditingController();
  final confirmPasswordController = TextEditingController();
  final formKey = GlobalKey<FormState>();

  bool isLoading = false;
  bool showCurrentPassword = false;
  bool showNewPassword = false;
  bool showConfirmPassword = false;

  @override
  void initState() {
    super.initState();
    // Pre-complete current password field
    currentPasswordController.text = widget.currentPassword;
  }

  @override
  void dispose() {
    currentPasswordController.dispose();
    newPasswordController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }

  /// Validate current password
  String? validateCurrentPassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Parola actuală este obligatorie';
    }
    if (value != widget.currentPassword) {
      return 'Parola actuală este incorectă';
    }
    return null;
  }

  /// Validate new password
  String? validateNewPassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Parola nouă este obligatorie';
    }
    if (value.length < 6) {
      return 'Parola nouă trebuie să aibă cel puțin 6 caractere';
    }
    if (value == widget.currentPassword) {
      return 'Parola nouă trebuie să fie diferită de cea actuală';
    }
    return null;
  }

  /// Validate confirm password
  String? validateConfirmPassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Confirmarea parolei este obligatorie';
    }
    if (value != newPasswordController.text) {
      return 'Parolele nu se potrivesc';
    }
    return null;
  }

  /// Handle password change
  Future<void> _handlePasswordChange() async {
    if (!formKey.currentState!.validate()) {
      return;
    }

    setState(() {
      isLoading = true;
    });

    try {
      // Validăm parola nouă
      if (!CredentialsLoader.isPasswordValid(newPasswordController.text)) {
        throw Exception('Parola nouă nu este validă');
      }

      // Actualizăm parola în sistem
      final success = await CredentialsLoader.updatePassword(
        widget.userEmail,
        newPasswordController.text,
      );

      if (!success) {
        throw Exception('Nu s-a putut actualiza parola');
      }

      // Simulate some processing time
      await Future.delayed(const Duration(milliseconds: 500));

      // Show success message
      Get.snackbar(
        'Parolă schimbată cu succes!',
        'Parola ta a fost actualizată în sistem. Te rugăm să te loghezi din nou cu noua parolă.',
        backgroundColor: AppPallete.successColor,
        colorText: AppPallete.whiteColor,
        duration: const Duration(seconds: 4),
        snackPosition: SnackPosition.BOTTOM,
      );

      // Close dialog
      Get.back();

      // Call callback if provided
      widget.onPasswordChanged?.call();
    } catch (e) {
      // Show error message
      Get.snackbar(
        'Eroare la schimbarea parolei',
        'Nu s-a putut schimba parola: ${e.toString()}',
        backgroundColor: AppPallete.errorColor,
        colorText: AppPallete.whiteColor,
        duration: const Duration(seconds: 4),
        snackPosition: SnackPosition.BOTTOM,
      );
    } finally {
      setState(() {
        isLoading = false;
      });
    }
  }

  /// Skip password change
  void _skipPasswordChange() {
    if (kDebugMode) {
      print('🔍 DEBUG: _skipPasswordChange called');
    }

    // Close dialog first
    Get.back();

    // Navigate directly to home page without using callback
    // Import AppRoutes and navigate directly
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (kDebugMode) {
        print('🔍 DEBUG: Navigating directly to home using AppRoutes');
      }

      // Import and use AppRoutes directly
      try {
        // Verificăm dacă UserController există și are datele necesare
        if (Get.isRegistered<UserController>()) {
          final userController = Get.find<UserController>();
          if (kDebugMode) {
            print(
              '🔍 DEBUG: UserController found, role: "${userController.userRole}"',
            );
          }

          // Navigăm direct pe baza rolului
          final userRole = userController.userRole.toLowerCase();
          String route;
          switch (userRole) {
            case 'admin':
              route = '/admin-home';
              break;
            case 'manager':
              route = '/manager-home';
              break;
            case 'user':
              route = '/user-home';
              break;
            case 'tester':
              route = '/tester-home';
              break;
            case 'demo':
              route = '/demo-home';
              break;
            default:
              route = '/admin-home'; // Default fallback
              break;
          }

          if (kDebugMode) {
            print('🔍 DEBUG: Navigating directly to route: $route');
          }
          Get.offAllNamed(route);
        } else {
          if (kDebugMode) {
            print('🔍 DEBUG: UserController not found, using callback');
          }
          widget.onPasswordChanged?.call();
        }
      } catch (e) {
        if (kDebugMode) {
          print('🔍 DEBUG: Error in direct navigation: $e');
        }
        // Fallback la callback
        widget.onPasswordChanged?.call();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Container(
        constraints: const BoxConstraints(maxWidth: 400),
        padding: const EdgeInsets.all(24),
        child: Form(
          key: formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: AppPallete.primaryColor.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(
                      Icons.lock_reset,
                      color: AppPallete.primaryColor,
                      size: 24,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Schimbă parola',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: AppPallete.textPrimary,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Te rugăm să schimbi parola pentru a-ți securiza contul',
                          style: TextStyle(
                            fontSize: 14,
                            color: AppPallete.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),

              // Current password field
              Text(
                'Parola actuală',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: AppPallete.textPrimary,
                ),
              ),
              const SizedBox(height: 8),
              TextFormField(
                controller: currentPasswordController,
                obscureText: !showCurrentPassword,
                validator: validateCurrentPassword,
                decoration: InputDecoration(
                  hintText: 'Introdu parola actuală',
                  suffixIcon: IconButton(
                    icon: Icon(
                      showCurrentPassword
                          ? Icons.visibility
                          : Icons.visibility_off,
                      color: AppPallete.greyColor,
                    ),
                    onPressed: () {
                      setState(() {
                        showCurrentPassword = !showCurrentPassword;
                      });
                    },
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(color: AppPallete.borderColor),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(color: AppPallete.borderColor),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(
                      color: AppPallete.primaryColor,
                      width: 2,
                    ),
                  ),
                  errorBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(color: AppPallete.errorColor),
                  ),
                  filled: true,
                  fillColor: AppPallete.cardBackground,
                ),
              ),
              const SizedBox(height: 16),

              // New password field
              Text(
                'Parola nouă',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: AppPallete.textPrimary,
                ),
              ),
              const SizedBox(height: 8),
              TextFormField(
                controller: newPasswordController,
                obscureText: !showNewPassword,
                validator: validateNewPassword,
                decoration: InputDecoration(
                  hintText: 'Introdu parola nouă (min. 6 caractere)',
                  suffixIcon: IconButton(
                    icon: Icon(
                      showNewPassword ? Icons.visibility : Icons.visibility_off,
                      color: AppPallete.greyColor,
                    ),
                    onPressed: () {
                      setState(() {
                        showNewPassword = !showNewPassword;
                      });
                    },
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(color: AppPallete.borderColor),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(color: AppPallete.borderColor),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(
                      color: AppPallete.primaryColor,
                      width: 2,
                    ),
                  ),
                  errorBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(color: AppPallete.errorColor),
                  ),
                  filled: true,
                  fillColor: AppPallete.cardBackground,
                ),
              ),
              const SizedBox(height: 16),

              // Confirm password field
              Text(
                'Confirmă parola nouă',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: AppPallete.textPrimary,
                ),
              ),
              const SizedBox(height: 8),
              TextFormField(
                controller: confirmPasswordController,
                obscureText: !showConfirmPassword,
                validator: validateConfirmPassword,
                decoration: InputDecoration(
                  hintText: 'Confirmă parola nouă',
                  suffixIcon: IconButton(
                    icon: Icon(
                      showConfirmPassword
                          ? Icons.visibility
                          : Icons.visibility_off,
                      color: AppPallete.greyColor,
                    ),
                    onPressed: () {
                      setState(() {
                        showConfirmPassword = !showConfirmPassword;
                      });
                    },
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(color: AppPallete.borderColor),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(color: AppPallete.borderColor),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(
                      color: AppPallete.primaryColor,
                      width: 2,
                    ),
                  ),
                  errorBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(color: AppPallete.errorColor),
                  ),
                  filled: true,
                  fillColor: AppPallete.cardBackground,
                ),
              ),
              const SizedBox(height: 24),

              // Action buttons
              Row(
                children: [
                  Expanded(
                    child: TextButton(
                      onPressed: isLoading ? null : _skipPasswordChange,
                      style: TextButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                          side: BorderSide(color: AppPallete.borderColor),
                        ),
                      ),
                      child: Text(
                        'Mai târziu',
                        style: TextStyle(
                          color: AppPallete.textSecondary,
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [AppPallete.gradient2, AppPallete.gradient1],
                          begin: Alignment.bottomLeft,
                          end: Alignment.topRight,
                        ),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: ElevatedButton(
                        onPressed: isLoading ? null : _handlePasswordChange,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppPallete.transparentColor,
                          shadowColor: AppPallete.transparentColor,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          padding: const EdgeInsets.symmetric(vertical: 16),
                        ),
                        child: isLoading
                            ? SizedBox(
                                height: 20,
                                width: 20,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  valueColor: AlwaysStoppedAnimation<Color>(
                                    AppPallete.whiteColor,
                                  ),
                                ),
                              )
                            : Text(
                                'Schimbă parola',
                                style: TextStyle(
                                  color: AppPallete.whiteColor,
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
