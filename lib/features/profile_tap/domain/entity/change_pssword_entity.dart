import 'package:equatable/equatable.dart';

class ChangePasswordEntity extends Equatable {
  const ChangePasswordEntity({this.message, this.token});

  final String? message;
  final String? token;

  @override
  List<Object?> get props => [message, token];
}
