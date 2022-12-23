part of 'notes_cubit.dart';

class NotesState extends Equatable {
  final bool isLoggedIn;
  final bool isLoading;
  final Notes notes;
  final String body;
  final String errorMessage;
  const NotesState({
    required this.isLoggedIn,
    required this.isLoading,
    required this.notes,
    required this.body,
    required this.errorMessage,
  });

  factory NotesState.initial() {
    return const NotesState(
      isLoggedIn: true,
      isLoading: false,
      body: "",
      notes: Notes(notes: []),
      errorMessage: "",
    );
  }

  @override
  List<Object> get props => [isLoading, notes, body, errorMessage, isLoggedIn];

  NotesState copyWith({
    bool? isLoading,
    Notes? notes,
    bool? isLoggedIn,
    String? body,
    String? errorMessage,
  }) {
    return NotesState(
      isLoggedIn: isLoggedIn ?? this.isLoggedIn,
      isLoading: isLoading ?? this.isLoading,
      notes: notes ?? this.notes,
      body: body ?? this.body,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }
}
