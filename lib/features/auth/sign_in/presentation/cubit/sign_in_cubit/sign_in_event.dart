sealed class SignInEvent {}

class SignIn extends SignInEvent {
  final String email;
  final String password;
  final bool rememberMe;

  SignIn({
    required this.email,
    required this.password,
    required this.rememberMe,
  });
}
