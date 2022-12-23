import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:frontend/features/notes/domain/repositories/note_repository.dart';
import 'package:frontend/features/notes/domain/usecases/add_note.dart';
import 'package:frontend/features/notes/domain/usecases/delete_note.dart';
import 'package:frontend/features/notes/domain/usecases/signout.dart';

import '../../domain/entities/note.dart';
import '../../domain/usecases/list_notes.dart';

part 'notes_state.dart';

class NotesCubit extends Cubit<NotesState> {
  final AddNoteUseCase _addNoteUseCase;
  final DeleteNoteUseCase _deleteNoteUseCase;
  final ListNotesUseCase _listNotesUseCase;
  final SignOutUseCase _signOutUseCase;
  NotesCubit({
    required NoteRepository noteRepository,
  })  : _addNoteUseCase = AddNoteUseCase(noteRepository),
        _deleteNoteUseCase = DeleteNoteUseCase(noteRepository),
        _listNotesUseCase = ListNotesUseCase(noteRepository),
        _signOutUseCase = SignOutUseCase(noteRepository),
        super(
          NotesState.initial(),
        );

  void init() async {
    emit(state.copyWith(isLoading: true));
    await Future.delayed(const Duration(seconds: 1));
    final response = await _listNotesUseCase();
    response.fold((l) async {
      emit(state.copyWith(
        isLoading: false,
        errorMessage: l.message,
      ));
      emit(state.copyWith(errorMessage: ''));
    }, (r) {
      emit(state.copyWith(
        isLoading: false,
        notes: r,
      ));
    });
  }

  void onBodyChange(String body) {
    emit(state.copyWith(body: body));
  }

  void addNote() async {
    emit(state.copyWith(isLoading: true));
    final response = await _addNoteUseCase(state.body);
    emit(state.copyWith(body: ''));
    response.fold((l) async {
      emit(state.copyWith(
        isLoading: false,
        errorMessage: l.message,
      ));
      await Future.delayed(const Duration(seconds: 1));
      emit(state.copyWith(errorMessage: ''));
    }, (r) async {
      init();
    });
  }

  void deleteNote(String id) async {
    emit(state.copyWith(isLoading: true));
    final response = await _deleteNoteUseCase(id);
    response.fold((l) async {
      emit(state.copyWith(
        isLoading: false,
        errorMessage: l.message,
      ));
      await Future.delayed(const Duration(seconds: 1));
      emit(state.copyWith(errorMessage: ''));
    }, (r) async {
      init();
    });
  }

  void signOut() async {
    emit(state.copyWith(isLoading: true));
    final response = await _signOutUseCase();
    response.fold((l) {
      emit(state.copyWith(isLoading: false, isLoggedIn: false));
    }, (r) {
      emit(state.copyWith(isLoggedIn: false, isLoading: false));
    });
  }
}
