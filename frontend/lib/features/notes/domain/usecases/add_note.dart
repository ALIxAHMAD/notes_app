import 'package:dartz/dartz.dart';
import 'package:frontend/features/notes/domain/repositories/note_repository.dart';

import '../../../../core/util/result/failure.dart';
import '../../../../core/util/result/success.dart';

class AddNoteUseCase {
  final NoteRepository repository;

  AddNoteUseCase(this.repository);

  Future<Either<Failure, Success>> call(String body) {
    return repository.addNote(body);
  }
}
