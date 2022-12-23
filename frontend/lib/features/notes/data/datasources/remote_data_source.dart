import 'package:frontend/features/notes/data/models/note.dart';

abstract class NoteRemoteDataSource {
  Future<void> addNote(String body);
  Future<void> deleteNote(String id);
  Future<Notes> listNotes();
  Future<void> signOut();
}
