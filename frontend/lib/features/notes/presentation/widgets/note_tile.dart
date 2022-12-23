import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:frontend/features/notes/presentation/cubit/notes_cubit.dart';

class NoteTile extends StatelessWidget {
  final String body;
  final String id;
  const NoteTile({
    Key? key,
    required this.id,
    required this.body,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: ListTile(
        shape: RoundedRectangleBorder(
          side: const BorderSide(
            width: 2,
            color: Colors.red,
          ),
          borderRadius: BorderRadius.circular(20),
        ),
        title: Text(
          body,
          style: const TextStyle(),
        ),
        trailing: IconButton(
          onPressed: () {
            BlocProvider.of<NotesCubit>(context).deleteNote(id);
          },
          icon: const Icon(Icons.delete),
        ),
      ),
    );
  }
}
