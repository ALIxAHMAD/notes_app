import 'package:equatable/equatable.dart';
import 'package:frontend/features/notes/domain/entities/note.dart' as entity;

class Note extends Equatable {
  final String id;
  final String body;

  const Note({required this.id, required this.body});

  @override
  List<Object> get props => [id, body];

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'body': body,
    };
  }

  factory Note.fromJson(Map<String, dynamic> map) {
    return Note(
      id: map['ID'],
      body: map['body'],
    );
  }
}

class Notes extends Equatable {
  final List<Note> notes;

  const Notes(this.notes);

  @override
  List<Object> get props => [notes];

  factory Notes.fromMap(Map<String, dynamic> map) {
    return Notes(
      List<Note>.from(
        map['result']!.map(
          (e) {
            if (e != null) {
              return Note.fromJson(e);
            }
          },
        ),
      ),
    );
  }

  entity.Notes toEntityNotes() {
    return entity.Notes(
      notes: notes
          .map<entity.Note>(
            (e) => entity.Note(
              body: e.body,
              id: e.id,
            ),
          )
          .toList(),
    );
  }
}

final Map<String, dynamic> ajson = {"ali": "ali"};
entity.Notes getnotes() {
  return Notes.fromMap(ajson).toEntityNotes();
}
