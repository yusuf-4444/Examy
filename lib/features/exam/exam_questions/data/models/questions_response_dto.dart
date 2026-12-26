import 'package:examy_app/features/exam/exam_questions/data/models/question_response_dto.dart';

import '../../domain/entities/question_entity.dart';

class QuestionsResponseDto {
  const QuestionsResponseDto({this.message, this.questions});

  factory QuestionsResponseDto.fromJson(Map<String, dynamic> json) {
    return QuestionsResponseDto(
      message: json['message'] as String?,
      questions: (json['questions'] as List<dynamic>?)
          ?.map((q) => QuestionDto.fromJson(q as Map<String, dynamic>))
          .toList(),
    );
  }

  final String? message;
  final List<QuestionDto>? questions;

  List<QuestionEntity> toDomain() =>
      (questions ?? []).map((q) => q.toDomain()).toList();
}
