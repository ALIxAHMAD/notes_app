part of 'signin_cubit.dart';

class SignInState extends Equatable {
  final bool isLoading;
  final String password;
  final String email;
  final bool isLoggedIn;
  final String errorMessage;

  const SignInState({
    required this.email,
    required this.password,
    required this.isLoading,
    required this.isLoggedIn,
    required this.errorMessage,
  });
  factory SignInState.initial() {
    return const SignInState(
      isLoading: false,
      isLoggedIn: false,
      errorMessage: "",
      password: "",
      email: "",
    );
  }

  @override
  List<Object?> get props => [isLoading, isLoggedIn, errorMessage, email, password];

  SignInState copyWith({
    bool? isLoading,
    bool? isLoggedIn,
    String? errorMessage,
    String? password,
    String? email,
    String? name,
  }) {
    return SignInState(
      email: email ?? this.email,
      password: password ?? this.password,
      isLoading: isLoading ?? this.isLoading,
      isLoggedIn: isLoggedIn ?? this.isLoggedIn,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }
}
