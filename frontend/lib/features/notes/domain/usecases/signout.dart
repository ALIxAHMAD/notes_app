import 'package:dartz/dartz.dart';
import 'package:frontend/core/util/result/success.dart';

import '../../../../core/util/result/failure.dart';
import '../repositories/note_repository.dart';

class SignOutUseCase {
  final NoteRepository repository;

  SignOutUseCase(this.repository);

  Future<Either<Failure, Success>> call() {
    return repository.signOut();
  }
}
