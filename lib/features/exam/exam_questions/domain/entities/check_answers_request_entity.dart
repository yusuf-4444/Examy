import 'package:equatable/equatable.dart';
import 'package:examy_app/features/exam/exam_questions/domain/entities/submitted_answer_entity.dart';

class CheckAnswersRequestEntity extends Equatable {
  const CheckAnswersRequestEntity({
    required this.answers,
    required this.time,
    required this.totalQuestions,
  });

  final List<SubmittedAnswerEntity> answers;
  final int time;
  final int totalQuestions;

  @override
  List<Object?> get props => [answers, time, totalQuestions];
}
