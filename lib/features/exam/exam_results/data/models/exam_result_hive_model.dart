import 'dart:convert';

import 'package:examy_app/features/exam/exam_questions/domain/entities/exam_result_entity.dart';
import 'package:examy_app/features/exam/exam_questions/domain/entities/question_entity.dart';
import 'package:hive_ce/hive_ce.dart';

part 'exam_result_hive_model.g.dart';

@HiveType(typeId: 0)
class ExamResultHiveModel extends HiveObject {
  @HiveField(0)
  final String examId;

  @HiveField(1)
  final String examTitle;

  @HiveField(2)
  final String subjectName;

  @HiveField(3)
  final int durationMinutes;

  @HiveField(4)
  final int correct;
  @HiveField(5)
  final int wrong;
  @HiveField(6)
  final double percentage;
  @HiveField(7)
  final DateTime createdAt;
  @HiveField(8)
  final String questionJson;

  ExamResultHiveModel({
    required this.examId,
    required this.examTitle,
    required this.subjectName,
    required this.durationMinutes,
    required this.correct,
    required this.wrong,
    required this.percentage,
    required this.createdAt,
    required this.questionJson,
  });

  factory ExamResultHiveModel.fromResult({
    required String examId,
    required int durationMinutes,
    required ExamResultEntity result,
    required List<QuestionEntity> questions,
  }) {
    final texts = {
      for (final q in questions)
        q.id: {for (final a in q.answers) a.key: a.text},
    };

    final rows = [
      for (final q in result.wrongQuestions)
        {
          'questionId': q.questionId,
          'questionText': q.questionText,
          'correctAnswer': q.correctAnswer,
          'userAnswer': q.inCorrectAnswer,
          'isCorrect': false,
          'answerTexts': texts[q.questionId] ?? {},
        },
      for (final q in result.correctQuestions)
        {
          'questionId': q.questionId,
          'questionText': q.questionText,
          'correctAnswer': q.correctAnswer,
          'userAnswer': q.correctAnswer,
          'isCorrect': true,
          'answerTexts': texts[q.questionId] ?? {},
        },
    ];

    return ExamResultHiveModel(
      examId: examId,
      examTitle: questions.first.titleName ?? '',
      subjectName: questions.first.subjectTitle ?? '',
      durationMinutes: durationMinutes,
      correct: result.correct,
      wrong: result.wrong,
      percentage: result.percentage,
      createdAt: DateTime.now(),
      questionJson: jsonEncode(rows),
    );
  }
}
