import 'package:equatable/equatable.dart';

class SubmittedAnswerEntity extends Equatable {
  const SubmittedAnswerEntity({
    required this.questionId,
    required this.selectedAnswer,
  });

  final String questionId;
  final String selectedAnswer;

  @override
  List<Object?> get props => [questionId, selectedAnswer];
}
