import 'package:examy_app/features/exam/exam_questions/domain/entities/exam_result_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'worng_questions_response_dto.g.dart';

@JsonSerializable()
class WrongQuestionsDto {
  WrongQuestionsDto({
    @JsonKey(name: "QID") required this.id,
    @JsonKey(name: "Question") required this.question,
    required this.inCorrectAnswer,
    required this.correctAnswer,
  });

  final String id;
  final String question;
  final String inCorrectAnswer;
  final String correctAnswer;

  factory WrongQuestionsDto.fromJson(Map<String, dynamic> json) =>
      _$WrongQuestionsDtoFromJson(json);

  WrongQuestions toDomain() {
    return WrongQuestions(
      questionId: id,
      questionText: question,
      inCorrectAnswer: inCorrectAnswer,
      correctAnswer: correctAnswer,
    );
  }
}
