import 'package:examy_app/features/exam/exam_questions/data/models/submitted_answers_request_dto.dart';
import 'package:examy_app/features/exam/exam_questions/domain/entities/check_answers_request_entity.dart';

class CheckAnswersRequestDto {
  final List<SubmittedAnswerDto> answers;
  final int time;

  const CheckAnswersRequestDto({required this.answers, required this.time});

  factory CheckAnswersRequestDto.fromEntity(CheckAnswersRequestEntity entity) {
    return CheckAnswersRequestDto(
      answers: entity.answers
          .map(
            (a) => SubmittedAnswerDto(
              questionId: a.questionId,
              selectedAnswer: a.selectedAnswer,
            ),
          )
          .toList(),
      time: entity.time,
    );
  }

  Map<String, dynamic> toJson() => {
    'answers': answers.map((a) => a.toJson()).toList(),
    'time': time,
  };
}
