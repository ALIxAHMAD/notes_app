import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:frontend/core/router/app_router.gr.dart';

import '../../../../../core/util/widgets/error_dialog.dart';
import '../../../../../core/util/widgets/have_account_check.dart';
import '../../../domain/repositories/auth_repo.dart';
import '../../cubit/signin/signin_cubit.dart';
import '../../widgets/background.dart';
import 'components/signin_form.dart';
import 'components/signin_top_image.dart';

class SignInScreen extends StatefulWidget {
  const SignInScreen({Key? key}) : super(key: key);

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  late final SignInCubit cubit;

  @override
  void initState() {
    super.initState();
    cubit = SignInCubit(
        authRepository: RepositoryProvider.of<AuthRepository>(context));
    cubit.init();
  }

  @override
  void dispose() {
    cubit.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<SignInCubit>(
          create: (_) => cubit,
        )
      ],
      child: const Background(
        child: SingleChildScrollView(child: SignInPage()),
      ),
    );
  }
}

class SignInPage extends StatelessWidget {
  const SignInPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<SignInCubit, SignInState>(
      listener: (context, state) async {
        if (state.isLoggedIn) {
          AutoRouter.of(context).replaceAll(
            const [NotesRoute()],
          );
        }
        if (state.errorMessage != "") {
          await showErrorDialog(context, state.errorMessage);
        }
      },
      builder: (context, state) {
        if (state.isLoading) {
          return Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: const <Widget>[
              CircularProgressIndicator(),
            ],
          );
        }
        return Column(
          children: <Widget>[
            const SignInScreenTopImage(),
            const SizedBox(height: 20),
            Row(
              textDirection: TextDirection.ltr,
              children: const [
                Spacer(),
                Expanded(
                  flex: 8,
                  child: SignInForm(),
                ),
                Spacer()
              ],
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                const Spacer(),
                AlreadyHaveAnAccountCheck(
                  login: true,
                  press: () {
                    AutoRouter.of(context).replaceAll(
                      const [SignUpRoute()],
                    );
                  },
                ),
                const Spacer(),
              ],
            ),
          ],
        );
      },
    );
  }
}
