import 'package:examy_app/features/exam/exam_questions/domain/entities/exam_result_entity.dart';
import 'package:examy_app/features/exam/exam_questions/domain/entities/question_entity.dart';
import 'package:examy_app/features/exam/exam_results/data/models/exam_result_hive_model.dart';

abstract interface class ExamResultsRepo {
  Future<void> saveResult({
    required String examId,
    required int durationMinutes,
    required ExamResultEntity result,
    required List<QuestionEntity> questions,
  });

  List<MapEntry<dynamic, ExamResultHiveModel>> getResults();

  ExamResultHiveModel? getResult(int key);
}
