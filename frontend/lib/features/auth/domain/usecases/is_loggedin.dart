import '../repositories/auth_repo.dart';

class IsLoggedInUseCase {
    final AuthRepository repository;

  IsLoggedInUseCase(this.repository);

  Future<bool> call() {
    return repository.isLoggedIn();
  }
}