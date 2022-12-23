import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:frontend/features/auth/domain/repositories/auth_repo.dart';
import 'package:frontend/features/auth/domain/usecases/is_loggedin.dart';
import 'package:frontend/features/auth/domain/usecases/sign_up.dart';

part 'sign_up_state.dart';

class SignUpCubit extends Cubit<SignUpState> {
  final SignUpUseCase _signUpUseCase;
  final IsLoggedInUseCase _isLoggedInUseCase;

  SignUpCubit({
    required AuthRepository authRepository,
  })  : _isLoggedInUseCase = IsLoggedInUseCase(authRepository),
        _signUpUseCase = SignUpUseCase(authRepository),
        super(SignUpState.initial());

  void init() async {
    emit(state.copyWith(isLoggedIn: await _isLoggedInUseCase()));
  }

  void passwordOnChange(String password) {
    emit(state.copyWith(password: password));
  }

  void emailOnChange(String email) {
    emit(state.copyWith(email: email));
  }

  void nameOnChange(String name) {
    emit(state.copyWith(name: name));
  }

  void signUp() async {
    emit(state.copyWith(isLoading: true));
    final response = await _signUpUseCase(
      state.name,
      state.password,
      state.email,
    );
    response.fold(
      (l) {
        emit(state.copyWith(isLoading: false, errorMessage: l.message));
        emit(state.copyWith(errorMessage: ""));
      },
      (r) {
        emit(state.copyWith(isLoading: false, isLoggedIn: true));
      },
    );
  }
}
