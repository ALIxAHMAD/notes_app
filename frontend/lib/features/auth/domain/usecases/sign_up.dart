import 'package:dartz/dartz.dart';
import 'package:frontend/features/auth/domain/repositories/auth_repo.dart';

import '../../../../core/util/result/failure.dart';
import '../../../../core/util/result/success.dart';

class SignUpUseCase {
  final AuthRepository repository;

  SignUpUseCase(this.repository);

  Future<Either<Failure, Success>> call(
    String username,
    String password,
    String email,
  ) {
    return repository.signUp(username, email, password);
  }
}
