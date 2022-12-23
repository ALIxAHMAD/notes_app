import 'package:dartz/dartz.dart';
import 'package:frontend/features/notes/domain/repositories/note_repository.dart';

import '../../../../core/util/result/failure.dart';
import '../../../../core/util/result/success.dart';

class DeleteNoteUseCase {
  final NoteRepository repository;

  DeleteNoteUseCase(this.repository);

  Future<Either<Failure, Success>> call(String id) {
    return repository.deleteNote(id);
  }
}
