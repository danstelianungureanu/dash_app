import 'package:common/error/failures.dart';
import 'package:domain/repository/auth_repository.dart';
import 'package:fpdart/fpdart.dart';
import 'credentials_loader.dart';
import 'credentials_config.dart';

export 'auth_credentials.dart';
export 'credentials_loader.dart';
export 'credentials_config.dart';
export 'entities/category_entity.dart';
export 'entities/product_entity.dart';
export 'services/supabase_service.dart';

class AuthRepositoryImpl implements AuthRepository {
  @override
  Future<Either<Failures, String>> LogInWithEmailPassword({
    required String email,
    required String password,
  }) async {
    try {
      // Ștergem cache-ul pentru a forța reîncărcarea credențialelor
      CredentialsLoader.clearCache();

      // Încercăm să folosim CredentialsLoader (JSON)
      try {
        if (await CredentialsLoader.isValidCredentials(email, password)) {
          final role = await CredentialsLoader.getRole(email, password);
          final name = await CredentialsLoader.getName(email, password);
          return right("Login successful! Welcome ${name ?? role ?? 'user'}");
        }
      } catch (e) {
        // Fallback la CredentialsConfig dacă JSON-ul nu poate fi citit
        if (CredentialsConfig.isValidCredentials(email, password)) {
          final role = CredentialsConfig.getRole(email, password);
          final name = CredentialsConfig.getName(email, password);
          return right("Login successful! Welcome ${name ?? role ?? 'user'}");
        }
      }

      return left(Failures("Invalid email or password"));
    } catch (e) {
      return left(Failures(e.toString()));
    }
  }
}
