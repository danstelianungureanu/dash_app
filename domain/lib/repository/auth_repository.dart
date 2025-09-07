import 'package:common/error/failures.dart';
import 'package:fpdart/fpdart.dart';

abstract interface class AuthRepository {
  Future<Either<Failures, String>> LogInWithEmailPassword({
    required String email,
    required String password,
  });
}
