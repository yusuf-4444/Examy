import 'package:equatable/equatable.dart';

class ExamResultEntity extends Equatable {
  const ExamResultEntity({
    required this.correct,
    required this.wrong,
    required this.percentage,
    required this.wrongQuestions,
    required this.correctQuestions,
  });

  final int correct;
  final int wrong;
  final double percentage;
  final List<WrongQuestions> wrongQuestions;
  final List<CorrectQuestions> correctQuestions;

  @override
  List<Object?> get props => [
    correct,
    wrong,
    percentage,
    wrongQuestions,
    correctQuestions,
  ];
}

class WrongQuestions extends Equatable {
  const WrongQuestions({
    required this.questionId,
    required this.questionText,
    required this.inCorrectAnswer,
    required this.correctAnswer,
  });

  final String questionId;
  final String questionText;
  final String inCorrectAnswer;
  final String correctAnswer;

  @override
  List<Object?> get props => [
    questionId,
    questionText,
    inCorrectAnswer,
    correctAnswer,
  ];
}

class CorrectQuestions extends Equatable {
  const CorrectQuestions({
    required this.questionId,
    required this.questionText,
    required this.correctAnswer,
  });

  final String questionId;
  final String questionText;
  final String correctAnswer;

  @override
  List<Object?> get props => [questionId, questionText, correctAnswer];
}
