import 'package:email_validator/email_validator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../cubit/signin/signin_cubit.dart';

class SignInForm extends StatefulWidget {
  const SignInForm({Key? key}) : super(key: key);

  @override
  State<SignInForm> createState() => _SignInFormState();
}

class _SignInFormState extends State<SignInForm> {
  final formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Form(
      key: formKey,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      child: Column(
        children: [
          TextFormField(
            keyboardType: TextInputType.emailAddress,
            textInputAction: TextInputAction.next,
            onChanged: BlocProvider.of<SignInCubit>(context).emailOnChange,
            decoration: const InputDecoration(
              enabledBorder: OutlineInputBorder(
                borderSide: BorderSide(
                  width: 2,
                  color: Colors.red,
                ),
              ),
              hintText: "Your email",
              prefixIcon: Padding(
                padding: EdgeInsets.all(8.0),
                child: Icon(Icons.email),
              ),
            ),
            validator: (email) =>
                email != null && !EmailValidator.validate(email)
                    ? "Invalid email"
                    : null,
          ),
          const SizedBox(height: 10),
          TextFormField(
            textInputAction: TextInputAction.done,
            obscureText: true,
            onChanged: ((value) => setState(
                  () {
                    BlocProvider.of<SignInCubit>(context)
                        .passwordOnChange(value);
                  },
                )),
            decoration: const InputDecoration(
              enabledBorder: OutlineInputBorder(
                borderSide: BorderSide(
                  width: 2,
                  color: Colors.red,
                ),
              ),
              hintText: "Your password",
              prefixIcon: Padding(
                padding: EdgeInsets.all(8.0),
                child: Icon(Icons.lock),
              ),
            ),
            validator: (password) => password != null && password.length < 6
                ? 'Invalid password'
                : null,
          ),
          const SizedBox(height: 16.0),
          Hero(
            tag: "signup_btn",
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                minimumSize: const Size.fromHeight(50),
              ),
              onPressed: formKey.currentState == null ||
                      !formKey.currentState!.validate()
                  ? null
                  : () {
                      BlocProvider.of<SignInCubit>(context).signIn();
                    },
              child: const Text(
                "Sign In",
              ),
            ),
          ),
        ],
      ),
    );
  }
}
