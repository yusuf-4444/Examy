import 'package:examy_app/features/exam/exam_questions/domain/entities/exam_result_entity.dart';
import 'package:examy_app/features/exam/exam_questions/domain/entities/question_entity.dart';
import 'package:examy_app/features/exam/exam_results/data/models/exam_result_hive_model.dart';
import 'package:examy_app/features/exam/exam_results/domain/repo/exam_results_repo.dart';
import 'package:injectable/injectable.dart';

@Injectable()
class ExamResultsUsecase {
  final ExamResultsRepo _repo;

  ExamResultsUsecase(this._repo);

  Future<void> saveResult({
    required String examId,
    required int durationMinutes,
    required ExamResultEntity result,
    required List<QuestionEntity> questions,
  }) {
    return _repo.saveResult(
      examId: examId,
      durationMinutes: durationMinutes,
      result: result,
      questions: questions,
    );
  }

  List<MapEntry<dynamic, ExamResultHiveModel>> getResults() =>
      _repo.getResults();

  ExamResultHiveModel? getResult(int key) => _repo.getResult(key);
}
