import 'package:examy_app/features/exam/exam_questions/domain/entities/exam_result_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'correct_questions_response_dto.g.dart';

@JsonSerializable()
class CorrectQuestionsDto {
  const CorrectQuestionsDto({
    @JsonKey(name: "QID") required this.id,
    @JsonKey(name: "Question") required this.question,
    required this.correctAnswer,
  });

  final String id;
  final String question;
  final String correctAnswer;

  factory CorrectQuestionsDto.fromJson(Map<String, dynamic> json) =>
      _$CorrectQuestionsDtoFromJson(json);

  CorrectQuestions toDomain() {
    return CorrectQuestions(
      questionId: id,
      questionText: question,
      correctAnswer: correctAnswer,
    );
  }
}
