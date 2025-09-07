import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:angrogo_dash/features/auth/prezentation/widgets/auth_field.dart';

void main() {
  group('AuthField Tests', () {
    late TextEditingController controller;

    setUp(() {
      controller = TextEditingController();
    });

    tearDown(() {
      controller.dispose();
    });

    testWidgets('should show password visibility toggle when isObscureText is true', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: AuthField(
              hintText: 'Password',
              controller: controller,
              isObscureText: true,
            ),
          ),
        ),
      );

      // Verifică dacă butonul de toggle este prezent
      expect(find.byIcon(Icons.visibility), findsOneWidget);
      expect(find.byIcon(Icons.visibility_off), findsNothing);
    });

    testWidgets('should not show password visibility toggle when isObscureText is false', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: AuthField(
              hintText: 'Email',
              controller: controller,
              isObscureText: false,
            ),
          ),
        ),
      );

      // Verifică dacă butonul de toggle nu este prezent
      expect(find.byIcon(Icons.visibility), findsNothing);
      expect(find.byIcon(Icons.visibility_off), findsNothing);
    });

    testWidgets('should toggle password visibility when icon is tapped', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: AuthField(
              hintText: 'Password',
              controller: controller,
              isObscureText: true,
            ),
          ),
        ),
      );

      // Inițial, parola ar trebui să fie ascunsă (visibility icon)
      expect(find.byIcon(Icons.visibility), findsOneWidget);
      expect(find.byIcon(Icons.visibility_off), findsNothing);

      // Apasă pe butonul de toggle
      await tester.tap(find.byIcon(Icons.visibility));
      await tester.pump();

      // După tap, parola ar trebui să fie vizibilă (visibility_off icon)
      expect(find.byIcon(Icons.visibility), findsNothing);
      expect(find.byIcon(Icons.visibility_off), findsOneWidget);

      // Apasă din nou pentru a ascunde parola
      await tester.tap(find.byIcon(Icons.visibility_off));
      await tester.pump();

      // Parola ar trebui să fie din nou ascunsă
      expect(find.byIcon(Icons.visibility), findsOneWidget);
      expect(find.byIcon(Icons.visibility_off), findsNothing);
    });

    testWidgets('should show correct tooltip for password visibility', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: AuthField(
              hintText: 'Password',
              controller: controller,
              isObscureText: true,
            ),
          ),
        ),
      );

      // Verifică tooltip-ul inițial
      final iconButton = tester.widget<IconButton>(find.byType(IconButton));
      expect(iconButton.tooltip, equals('Hide password'));

      // Apasă pe buton pentru a schimba vizibilitatea
      await tester.tap(find.byIcon(Icons.visibility));
      await tester.pump();

      // Verifică tooltip-ul după schimbare
      final iconButtonAfter = tester.widget<IconButton>(find.byType(IconButton));
      expect(iconButtonAfter.tooltip, equals('Show password'));
    });
  });
} 