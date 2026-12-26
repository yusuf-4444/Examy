import 'package:equatable/equatable.dart';

class AnswerEntity extends Equatable {
  const AnswerEntity({required this.key, required this.text});

  final String key;
  final String text;

  @override
  List<Object?> get props => [key, text];
}
