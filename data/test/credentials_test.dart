// import 'package:flutter_test/flutter_test.dart';
// import 'package:data/credentials_config.dart';
// import 'package:data/credentials_loader.dart';

// void main() {
//   group('Credentials Tests', () {
//     test('Demo user should be valid in CredentialsConfig', () {
//       final isValid = CredentialsConfig.isValidCredentials('demo@example.com', 'demo123');
//       expect(isValid, isTrue);
      
//       final role = CredentialsConfig.getRole('demo@example.com', 'demo123');
//       expect(role, equals('demo'));
      
//       final name = CredentialsConfig.getName('demo@example.com', 'demo123');
//       expect(name, equals('Demo User'));
//     });

//     test('Demo user should be available in CredentialsConfig', () {
//       final emails = CredentialsConfig.availableEmails;
//       expect(emails, contains('demo@example.com'));
      
//       final roles = CredentialsConfig.availableRoles;
//       expect(roles, contains('demo'));
//     });

//     test('CredentialsLoader should work with demo user', () async {
//       // Clear cache to ensure fresh loading
//       CredentialsLoader.clearCache();
      
//       final isValid = await CredentialsLoader.isValidCredentials('demo@example.com', 'demo123');
//       expect(isValid, isTrue);
      
//       final role = await CredentialsLoader.getRole('demo@example.com', 'demo123');
//       expect(role, equals('demo'));
      
//       final name = await CredentialsLoader.getName('demo@example.com', 'demo123');
//       expect(name, equals('Demo User'));
//     });

//     test('Invalid credentials should fail', () {
//       final isValid = CredentialsConfig.isValidCredentials('invalid@example.com', 'wrongpassword');
//       expect(isValid, isFalse);
      
//       final role = CredentialsConfig.getRole('invalid@example.com', 'wrongpassword');
//       expect(role, isNull);
//     });
//   });
// } 