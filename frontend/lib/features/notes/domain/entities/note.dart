class Notes {
  final List<Note> notes;
  const Notes({
    required this.notes,
  });
}

class Note {
  final String id;
  final String body;
  const Note({
    required this.id,
    required this.body,
  });
}
