import 'package:auto_route/auto_route.dart';
import 'package:frontend/features/auth/presentation/pages/signin/signin_screen.dart';

import '../../features/auth/presentation/pages/signup/signup_screen.dart';
import '../../features/notes/presentation/pages/notes.dart';

@MaterialAutoRouter(
  replaceInRouteName: 'Page|Screen,Route',
  routes: <AutoRoute>[
    CustomRoute(
      page: SignUpScreen,
      initial: true,
      transitionsBuilder: TransitionsBuilders.noTransition,
    ),
    CustomRoute(
      page: SignInScreen,
      transitionsBuilder: TransitionsBuilders.noTransition,
    ),
    CustomRoute(
      page: NotesPage,
      transitionsBuilder: TransitionsBuilders.noTransition,
    ),
  ],
)
class $AppRouter {}
