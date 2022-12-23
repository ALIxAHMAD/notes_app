// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:dartz/dartz.dart';

import 'package:frontend/core/util/result/failure.dart';
import 'package:frontend/core/util/result/success.dart';
import 'package:frontend/features/notes/data/datasources/remote_data_source.dart';
import 'package:frontend/features/notes/domain/entities/note.dart';

import '../../domain/repositories/note_repository.dart';

class NoteRepositoryImp implements NoteRepository {
  final NoteRemoteDataSource dataSource;

  NoteRepositoryImp({
    required this.dataSource,
  });
  @override
  Future<Either<Failure, Success>> addNote(String body) async {
    try {
      await dataSource.addNote(body);
      return Right(Success());
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Success>> deleteNote(String id) async {
    try {
      await dataSource.deleteNote(id);
      return Right(Success());
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Notes>> listNotes() async {
    try {
      final notes = await dataSource.listNotes();
      return Right(notes.toEntityNotes());
    } catch (e) {
      if (e.toString() == "unauthorized") {
        return Left(ServerFailure(e.toString()));
      }
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Success>> signOut() async {
    try {
      await dataSource.signOut();
      return Right(Success());
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}
