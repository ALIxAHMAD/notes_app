part of 'sign_up_cubit.dart';

class SignUpState extends Equatable {
  final bool isLoading;
  final String password;
  final String email;
  final String name;
  final bool isLoggedIn;
  final String errorMessage;

  const SignUpState({
    required this.name,
    required this.email,
    required this.password,
    required this.isLoading,
    required this.isLoggedIn,
    required this.errorMessage,
  });
  factory SignUpState.initial() {
    return const SignUpState(
      isLoading: false,
      isLoggedIn: false,
      errorMessage: "",
      password: "",
      email: "",
      name: "",
    );
  }

  @override
  List<Object?> get props =>
      [isLoading, isLoggedIn, errorMessage, name, email, password];

  SignUpState copyWith({
    bool? isLoading,
    bool? isLoggedIn,
    String? errorMessage,
    String? password,
    String? email,
    String? name,
  }) {
    return SignUpState(
      name: name ?? this.name,
      email: email ?? this.email,
      password: password ?? this.password,
      isLoading: isLoading ?? this.isLoading,
      isLoggedIn: isLoggedIn ?? this.isLoggedIn,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }
}
