import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:frontend/core/localstorage/flutter-secure-storage/repository.dart';
import 'package:frontend/features/notes/data/datasources/http/http_data_source.dart';
import 'package:frontend/features/notes/data/repositories/note_repository_imp.dart';
import 'package:frontend/features/notes/domain/repositories/note_repository.dart';
import 'package:http/http.dart' as http;
import 'package:frontend/features/auth/data/datasources/http/http_data_source.dart';
import 'package:frontend/features/auth/data/repositories/auth_repo_imp.dart';
import 'package:frontend/features/auth/domain/repositories/auth_repo.dart';

import 'core/router/app_router.gr.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  MyApp({Key? key}) : super(key: key);
  final _appRouter = AppRouter();
  final localStorage = SecureStorage();
  final client = http.Client();

  @override
  Widget build(BuildContext context) {
    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider<AuthRepository>(
          create: (context) {
            return AuthRepositoryImp(
              dataSource: HttpAuthRemoteDataSource(
                client: client,
                localStorage: localStorage,
              ),
            );
          },
        ),
        RepositoryProvider<NoteRepository>(
          create: (context) {
            return NoteRepositoryImp(
              dataSource: HttpNoteDataSource(
                client: client,
                localStorage: localStorage,
              ),
            );
          },
        )
      ],
      child: MaterialApp.router(
        theme: ThemeData(primarySwatch: Colors.red),
        routerDelegate: _appRouter.delegate(),
        routeInformationParser: _appRouter.defaultRouteParser(),
      ),
    );
  }
}
