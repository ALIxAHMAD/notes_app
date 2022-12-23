import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:frontend/core/router/app_router.gr.dart';
import 'package:frontend/features/auth/domain/repositories/auth_repo.dart';
import 'package:frontend/features/auth/presentation/cubit/signup/sign_up_cubit.dart';
import 'package:frontend/features/auth/presentation/pages/signup/components/signup_form.dart';
import 'package:frontend/features/auth/presentation/pages/signup/components/signup_top_image.dart';
import 'package:frontend/features/auth/presentation/widgets/background.dart';

import '../../../../../core/util/widgets/error_dialog.dart';
import '../../../../../core/util/widgets/have_account_check.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({Key? key}) : super(key: key);

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  late final SignUpCubit cubit;

  @override
  void initState() {
    super.initState();
    cubit = SignUpCubit(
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
        BlocProvider<SignUpCubit>(
          create: (_) => cubit,
        )
      ],
      child: Background(
        child: SingleChildScrollView(child: SignUpPage()),
      ),
    );
  }
}

class SignUpPage extends StatelessWidget {
  final formKey = GlobalKey<FormState>();
  SignUpPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<SignUpCubit, SignUpState>(
      listener: (context, state) async {
        if (state.errorMessage != "") {
          await showErrorDialog(context, state.errorMessage);
        }
      },
      builder: (context, state) {
        if (state.isLoggedIn) {
          AutoRouter.of(context).replaceAll(
            const [NotesRoute()],
          );
        }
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
            const SignUpScreenTopEmage(),
            const SizedBox(height: 20),
            Row(
              textDirection: TextDirection.ltr,
              children: const [
                Spacer(),
                Expanded(
                  flex: 8,
                  child: SignUpForm(),
                ),
                Spacer()
              ],
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                const Spacer(),
                AlreadyHaveAnAccountCheck(
                  login: false,
                  press: () {
                    AutoRouter.of(context).replaceAll(
                      const [SignInRoute()],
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
