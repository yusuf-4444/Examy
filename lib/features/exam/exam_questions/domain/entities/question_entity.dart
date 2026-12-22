import 'package:examy_app/features/exam/exam_questions/domain/entities/answer_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'question_entity.freezed.dart';

enum QuestionType { singleChoice, multipleChoice }

@freezed
abstract class QuestionEntity with _$QuestionEntity {
  const factory QuestionEntity({
    required String id,
    required String text,
    required QuestionType type,
    required List<AnswerEntity> answers,
    String? titleName,
    String? subjectTitle,
  }) = _QuestionEntity;
}
