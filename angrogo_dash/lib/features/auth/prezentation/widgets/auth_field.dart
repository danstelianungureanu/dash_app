import 'package:angrogo_dash/core/theme/app_pallete.dart';
import 'package:flutter/material.dart';

class AuthField extends StatefulWidget {
  final String hintText;
  final TextEditingController controller;
  final bool isObscureText;
  final TextInputType? keyboardType;
  final String? Function(String?)? validator;
  final Function(String)?
  onEmailChanged; // Callback pentru validarea email-ului
  final bool isEmailField; // Flag pentru a identifica câmpul de email
  final bool isEmailValid; // Starea de validare a email-ului
  final bool isEmailChecking; // Starea de verificare
  final String? emailValidationMessage; // Mesajul de validare
  final TextInputAction? textInputAction; // Acțiunea butonului de pe keyboard
  final ValueChanged<String>?
  onFieldSubmitted; // Callback când se apasă butonul de pe keyboard

  const AuthField({
    super.key,
    required this.hintText,
    required this.controller,
    this.isObscureText = false,
    this.keyboardType,
    this.validator,
    this.onEmailChanged,
    this.isEmailField = false,
    this.isEmailValid = false,
    this.isEmailChecking = false,
    this.emailValidationMessage,
    this.textInputAction,
    this.onFieldSubmitted,
  });

  @override
  State<AuthField> createState() => _AuthFieldState();
}

class _AuthFieldState extends State<AuthField> {
  bool _obscureText = false;

  @override
  void initState() {
    super.initState();
    _obscureText = widget.isObscureText;

    // Adăugăm listener pentru câmpul de email
    if (widget.isEmailField && widget.onEmailChanged != null) {
      widget.controller.addListener(_onEmailChanged);
    }
  }

  @override
  void dispose() {
    if (widget.isEmailField && widget.onEmailChanged != null) {
      widget.controller.removeListener(_onEmailChanged);
    }
    super.dispose();
  }

  void _onEmailChanged() {
    if (widget.onEmailChanged != null) {
      final email = widget.controller.text.trim();
      if (email.isNotEmpty) {
        // Validăm email-ul
        widget.onEmailChanged!(email);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextFormField(
          controller: widget.controller,
          decoration: InputDecoration(
            hintText: widget.hintText,
            // Adăugăm indicator de validare pentru email sau toggle pentru parolă
            suffixIcon: _buildSuffixIcon(),
          ),
          validator:
              widget.validator ??
              (value) {
                // Validarea de bază pentru câmpurile obligatorii
                if (value == null || value.isEmpty) {
                  return "${widget.hintText} is missing!";
                }

                // Validare specială pentru email
                if (widget.isEmailField) {
                  if (!widget.isEmailValid &&
                      widget.emailValidationMessage != null) {
                    return widget.emailValidationMessage;
                  }
                }

                return null;
              },
          obscureText: _obscureText,
          keyboardType: widget.keyboardType,
          textInputAction: widget.textInputAction,
          onFieldSubmitted: widget.onFieldSubmitted,
        ),
        // Afișăm mesajul de validare sub câmp doar dacă utilizatorul a început să scrie
        if (widget.isEmailField &&
            widget.emailValidationMessage != null &&
            widget.controller.text.isNotEmpty)
          Padding(
            padding: const EdgeInsets.only(top: 4.0, left: 12.0),
            child: Row(
              children: [
                Icon(
                  widget.isEmailValid ? Icons.check_circle : Icons.error,
                  size: 16,
                  color: widget.isEmailValid
                      ? AppPallete.successColor
                      : AppPallete.errorColor,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    widget.emailValidationMessage!,
                    style: TextStyle(
                      fontSize: 12,
                      color: widget.isEmailValid
                          ? AppPallete.successColor
                          : AppPallete.errorColor,
                    ),
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }

  Widget? _buildSuffixIcon() {
    if (widget.isEmailField && !widget.isObscureText) {
      return _buildEmailValidationIcon();
    } else if (widget.isObscureText) {
      return _buildPasswordToggleIcon();
    }
    return null;
  }

  Widget _buildEmailValidationIcon() {
    if (widget.isEmailChecking) {
      return const Padding(
        padding: EdgeInsets.all(12.0),
        child: SizedBox(
          width: 16,
          height: 16,
          child: CircularProgressIndicator(strokeWidth: 2),
        ),
      );
    }

    if (widget.isEmailValid) {
      return const Padding(
        padding: EdgeInsets.all(12.0),
        child: Icon(
          Icons.check_circle,
          color: AppPallete.successColor,
          size: 20,
        ),
      );
    }

    // Afișăm iconița de eroare doar dacă există un mesaj de validare și câmpul nu este gol
    if (widget.emailValidationMessage != null &&
        !widget.isEmailValid &&
        widget.controller.text.isNotEmpty) {
      return const Padding(
        padding: EdgeInsets.all(12.0),
        child: Icon(Icons.error, color: AppPallete.errorColor, size: 20),
      );
    }

    return const SizedBox.shrink();
  }

  Widget _buildPasswordToggleIcon() {
    return IconButton(
      splashColor: AppPallete.transparentColor,
      icon: Icon(
        !_obscureText ? Icons.visibility : Icons.visibility_off,
        color: AppPallete.greyColor,
      ),
      onPressed: () {
        setState(() {
          _obscureText = !_obscureText;
        });
      },
      tooltip: _obscureText ? 'Hide password' : 'Show password',
    );
  }
}
