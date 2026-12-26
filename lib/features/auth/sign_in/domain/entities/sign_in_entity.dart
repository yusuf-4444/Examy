import 'package:equatable/equatable.dart';

class SignInEntity extends Equatable {
  const SignInEntity({
    required this.email,
    required this.password,
    required this.rememberMe,
  });

  final String email;
  final String password;
  final bool rememberMe;

  @override
  List<Object?> get props => [email, password, rememberMe];
}
