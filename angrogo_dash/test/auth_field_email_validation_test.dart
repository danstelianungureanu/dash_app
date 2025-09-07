import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:angrogo_dash/features/auth/prezentation/widgets/auth_field.dart';

void main() {
  group('AuthField Email Validation Tests', () {
    late TextEditingController controller;

    setUp(() {
      controller = TextEditingController();
    });

    tearDown(() {
      controller.dispose();
    });

    testWidgets('should show email validation icon when isEmailField is true', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: AuthField(
              hintText: 'Email',
              controller: controller,
              isEmailField: true,
              isEmailValid: false,
              isEmailChecking: false,
              emailValidationMessage: 'Test message',
            ),
          ),
        ),
      );

      // Verifică dacă iconul de validare este prezent
      expect(find.byIcon(Icons.error), findsOneWidget);
    });

    testWidgets('should show loading indicator when checking email', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: AuthField(
              hintText: 'Email',
              controller: controller,
              isEmailField: true,
              isEmailValid: false,
              isEmailChecking: true,
              emailValidationMessage: null,
            ),
          ),
        ),
      );

      // Verifică dacă indicatorul de loading este prezent
      expect(find.byType(CircularProgressIndicator), findsOneWidget);
    });

    testWidgets('should show success icon when email is valid', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: AuthField(
              hintText: 'Email',
              controller: controller,
              isEmailField: true,
              isEmailValid: true,
              isEmailChecking: false,
              emailValidationMessage: 'User found!',
            ),
          ),
        ),
      );

      // Verifică dacă iconul de succes este prezent
      expect(find.byIcon(Icons.check_circle), findsOneWidget);
    });

    testWidgets('should show validation message below email field', (
      WidgetTester tester,
    ) async {
      const validationMessage = 'User not found. Please check your email.';

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: AuthField(
              hintText: 'Email',
              controller: controller,
              isEmailField: true,
              isEmailValid: false,
              isEmailChecking: false,
              emailValidationMessage: validationMessage,
            ),
          ),
        ),
      );

      // Verifică dacă mesajul de validare este afișat
      expect(find.text(validationMessage), findsOneWidget);

      // Verifică dacă iconul de eroare este prezent
      expect(find.byIcon(Icons.error), findsOneWidget);
    });

    testWidgets('should not show validation for non-email fields', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: AuthField(
              hintText: 'Name',
              controller: controller,
              isEmailField: false,
              isEmailValid: false,
              isEmailChecking: false,
              emailValidationMessage: 'Test message',
            ),
          ),
        ),
      );

      // Verifică că nu sunt afișate iconuri de validare
      expect(find.byIcon(Icons.check_circle), findsNothing);
      expect(find.byIcon(Icons.error), findsNothing);
      expect(find.byType(CircularProgressIndicator), findsNothing);
    });

    testWidgets('should call onEmailChanged callback when email is typed', (
      WidgetTester tester,
    ) async {
      bool callbackCalled = false;
      String? callbackEmail;

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: AuthField(
              hintText: 'Email',
              controller: controller,
              isEmailField: true,
              onEmailChanged: (email) {
                callbackCalled = true;
                callbackEmail = email;
              },
            ),
          ),
        ),
      );

      // Simulează introducerea unui email
      await tester.enterText(find.byType(TextFormField), 'test@example.com');
      await tester.pump();

      // Verifică că callback-ul a fost apelat
      expect(callbackCalled, isTrue);
      expect(callbackEmail, equals('test@example.com'));
    });

    testWidgets('should show password toggle for password fields', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: AuthField(
              hintText: 'Password',
              controller: controller,
              isObscureText: true,
              isEmailField: false,
            ),
          ),
        ),
      );

      // Verifică că butonul de toggle pentru parolă este prezent
      expect(find.byIcon(Icons.visibility), findsOneWidget);
    });
  });
}
