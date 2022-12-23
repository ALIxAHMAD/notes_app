import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../domain/repositories/auth_repo.dart';
import '../../../domain/usecases/is_loggedin.dart';
import '../../../domain/usecases/sign_in.dart';

part 'signin_state.dart';

class SignInCubit extends Cubit<SignInState> {
  final SignInUseCase _signInUseCase;
  final IsLoggedInUseCase _isLoggedInUseCase;

  SignInCubit({
    required AuthRepository authRepository,
  })  : _isLoggedInUseCase = IsLoggedInUseCase(authRepository),
        _signInUseCase = SignInUseCase(authRepository),
        super(SignInState.initial());

  void init() async {
    emit(state.copyWith(isLoggedIn: await _isLoggedInUseCase()));
  }

  void passwordOnChange(String password) {
    emit(state.copyWith(password: password));
  }

  void emailOnChange(String email) {
    emit(state.copyWith(email: email));
  }

  void signIn() async {
    emit(state.copyWith(isLoading: true, errorMessage: ""));
    final response = await _signInUseCase(
      state.password,
      state.email,
    );
    response.fold((l) {
      emit(state.copyWith(isLoading: false, errorMessage: l.message));
      emit(state.copyWith(isLoading: false, errorMessage: ""));
    }, (r) {
      emit(state.copyWith(
          isLoading: false, isLoggedIn: true, errorMessage: "done"));
    });
  }
}
