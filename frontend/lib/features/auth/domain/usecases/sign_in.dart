import 'package:dartz/dartz.dart';
import 'package:frontend/core/util/result/failure.dart';
import 'package:frontend/core/util/result/success.dart';
import 'package:frontend/features/auth/domain/repositories/auth_repo.dart';

class SignInUseCase {
  final AuthRepository repository;

  SignInUseCase(this.repository);

  Future<Either<Failure, Success>> call(
    String email,
    String password,
  ) {
    return repository.signIn(email, password);
  }
}
