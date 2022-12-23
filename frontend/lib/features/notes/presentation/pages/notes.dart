import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:frontend/core/router/app_router.gr.dart';
import 'package:frontend/features/notes/presentation/cubit/notes_cubit.dart';
import 'package:frontend/features/notes/presentation/widgets/note_tile.dart';

import '../../../../core/util/widgets/error_dialog.dart';
import '../../domain/repositories/note_repository.dart';

class NotesPage extends StatefulWidget {
  const NotesPage({Key? key}) : super(key: key);

  @override
  State<NotesPage> createState() => _NotesPageState();
}

class _NotesPageState extends State<NotesPage> {
  late final NotesCubit cubit;

  @override
  void initState() {
    super.initState();
    cubit = NotesCubit(
      noteRepository: RepositoryProvider.of<NoteRepository>(
        context,
      ),
    );

    cubit.init();
  }

  @override
  void dispose() {
    cubit.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => cubit,
      child: BlocConsumer<NotesCubit, NotesState>(
        bloc: cubit,
        builder: (context, state) {
          return Scaffold(
            appBar: AppBar(
              title: const Text("Notes"),
              actions: [
                IconButton(
                  onPressed: () {
                    cubit.signOut();
                  },
                  icon: const Icon(Icons.logout),
                )
              ],
            ),
            body: state.isLoading
                ? const Center(
                    child: CircularProgressIndicator(),
                  )
                : ListView.builder(
                    itemCount: state.notes.notes.length + 1,
                    itemBuilder: (context, index) {
                      if (index == 0) {
                        return Padding(
                          padding: const EdgeInsets.all(10.0),
                          child: Card(
                            elevation: 3,
                            child: Column(
                              children: [
                                Padding(
                                  padding: const EdgeInsets.all(16.0),
                                  child: TextFormField(
                                    keyboardType: TextInputType.emailAddress,
                                    textInputAction: TextInputAction.newline,
                                    onChanged: cubit.onBodyChange,
                                    maxLines: 10,
                                    minLines: 1,
                                    decoration: const InputDecoration(
                                      hintText: "Note",
                                    ),
                                  ),
                                ),
                                ElevatedButton(
                                  onPressed: () {
                                    cubit.addNote();
                                  },
                                  child: const Text("Add"),
                                ),
                                const SizedBox(height: 10),
                              ],
                            ),
                          ),
                        );
                      }
                      final note = state.notes.notes[index - 1];
                      return NoteTile(
                        id: note.id,
                        body: note.body,
                      );
                    },
                  ),
          );
        },
        listener: (context, state) async {
          if (state.isLoggedIn == false) {
            AutoRouter.of(context).replaceAll(
              const [SignUpRoute()],
            );
          }
          if (state.errorMessage != "") {
            await showErrorDialog(context, state.errorMessage);
          }
        },
      ),
    );
  }
}
