import 'package:equatable/equatable.dart';

class SignUpEntityRequest extends Equatable {
  const SignUpEntityRequest({
    required this.username,
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.password,
    required this.rePassword,
    required this.phoneNumber,
  });

  final String username;
  final String firstName;
  final String lastName;
  final String email;
  final String password;
  final String rePassword;
  final String phoneNumber;

  @override
  List<Object?> get props => [
    username,
    firstName,
    lastName,
    email,
    password,
    rePassword,
    phoneNumber,
  ];
}
