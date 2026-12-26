import 'package:examy_app/features/exam/exam_questions/data/models/answer_response_dto.dart';
import 'package:examy_app/features/exam/exam_questions/domain/entities/question_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:material_ui/material_ui.dart';

class QuestionDto {
  const QuestionDto({
    @JsonKey(name: '_id') required this.id,
    required this.question,
    required this.type,
    required this.answers,
    this.titleName,
    this.subjectTitle,
  });

  final String id;
  final String question;
  final String type;
  final List<AnswerDto>? answers;
  final String? titleName;
  final String? subjectTitle;

  factory QuestionDto.fromJson(Map<String, dynamic> json) {
    final exam = json['exam'] as Map<String, dynamic>?;
    final subject = json['subject'] as Map<String, dynamic>?;
    debugPrint(json.toString());

    return QuestionDto(
      id: json['_id'] as String,
      question: json['question'] as String,
      type: json['type'] as String,
      answers: (json['answers'] as List<dynamic>?)
          ?.map((a) => AnswerDto.fromJson(a as Map<String, dynamic>))
          .toList(),
      titleName: exam?['title'] as String?,
      subjectTitle: subject?['name'] as String?,
    );
  }

  QuestionEntity toDomain() => QuestionEntity(
    id: id ?? '',
    text: question,
    type: type == 'single_choice'
        ? QuestionType.singleChoice
        : QuestionType.multipleChoice,
    answers: (answers ?? []).map((a) => a.toDomain()).toList(),
    titleName: titleName,
    subjectTitle: subjectTitle,
  );
}
