import 'package:examy_app/features/exam/exam_questions/data/models/correct_questions_response_dto.dart';
import 'package:examy_app/features/exam/exam_questions/data/models/worng_questions_response_dto.dart';
import 'package:examy_app/features/exam/exam_questions/domain/entities/exam_result_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

@JsonSerializable()
class CheckAnswersResponseDto {
  const CheckAnswersResponseDto({
    required this.message,
    required this.correct,
    required this.wrong,
    required this.total,
    @JsonKey(name: 'WrongQuestions') required this.wrongQuestions,
    @JsonKey(name: 'correctQuestions') required this.correctQuestions,
  });

  final String? message;
  final int? correct;
  final int? wrong;
  final String? total;
  final List<WrongQuestionsDto> wrongQuestions;
  final List<CorrectQuestionsDto> correctQuestions;

  factory CheckAnswersResponseDto.fromJson(Map<String, dynamic> json) {
    return CheckAnswersResponseDto(
      message: json['message'],
      correct: json['correct'],
      wrong: json['wrong'],
      total: json['total'],
      wrongQuestions: (json['WrongQuestions'] as List<dynamic>)
          .map((q) => WrongQuestionsDto.fromJson(q as Map<String, dynamic>))
          .toList(),
      correctQuestions: (json['correctQuestions'] as List<dynamic>)
          .map((q) => CorrectQuestionsDto.fromJson(q as Map<String, dynamic>))
          .toList(),
    );
  }

  ExamResultEntity toDomain(int totalQuestions) {
    final c = correct ?? 0;
    return ExamResultEntity(
      correct: c,
      wrong: totalQuestions - c,
      percentage: totalQuestions == 0 ? 0 : (c / totalQuestions * 100),
      wrongQuestions: wrongQuestions.map((q) => q.toDomain()).toList(),
      correctQuestions: correctQuestions.map((q) => q.toDomain()).toList(),
    );
  }
}
