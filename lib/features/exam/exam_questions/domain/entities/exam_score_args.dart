import 'package:examy_app/features/exam/exam_questions/domain/entities/exam_result_entity.dart';

class ExamScoreArgs {
  final ExamResultEntity result;
  final String examId;
  final int durationMinutes;

  ExamScoreArgs({
    required this.result,
    required this.examId,
    required this.durationMinutes,
  });
}
