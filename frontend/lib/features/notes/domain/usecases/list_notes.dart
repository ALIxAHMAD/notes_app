import 'package:dartz/dartz.dart';
import 'package:frontend/features/notes/domain/entities/note.dart';
import 'package:frontend/features/notes/domain/repositories/note_repository.dart';

import '../../../../core/util/result/failure.dart';

class ListNotesUseCase {
  final NoteRepository repository;

  ListNotesUseCase(this.repository);

  Future<Either<Failure, Notes>> call() {
    return repository.listNotes();
  }
}
