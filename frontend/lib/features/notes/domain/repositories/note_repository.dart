import 'package:dartz/dartz.dart';

import '../../../../core/util/result/failure.dart';
import '../../../../core/util/result/success.dart';
import '../entities/note.dart';

abstract class NoteRepository {
  Future<Either<Failure, Success>> addNote(String body);

  Future<Either<Failure, Success>> deleteNote(String id);

  Future<Either<Failure, Notes>> listNotes();

  Future<Either<Failure, Success>> signOut();
}
