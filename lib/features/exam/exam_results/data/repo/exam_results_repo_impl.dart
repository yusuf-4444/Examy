import 'package:examy_app/features/exam/exam_questions/domain/entities/exam_result_entity.dart';
import 'package:examy_app/features/exam/exam_questions/domain/entities/question_entity.dart';
import 'package:examy_app/features/exam/exam_results/data/data_source.dart/exam_results_local_data_source.dart'
    show ExamResultsLocalDataSource;
import 'package:examy_app/features/exam/exam_results/data/models/exam_result_hive_model.dart';
import 'package:examy_app/features/exam/exam_results/domain/repo/exam_results_repo.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: ExamResultsRepo)
class ExamResultsRepoImpl implements ExamResultsRepo {
  final ExamResultsLocalDataSource _localDataSource;

  ExamResultsRepoImpl(this._localDataSource);

  @override
  Future<void> saveResult({
    required String examId,
    required int durationMinutes,
    required ExamResultEntity result,
    required List<QuestionEntity> questions,
  }) {
    return _localDataSource.saveResult(
      ExamResultHiveModel.fromResult(
        examId: examId,
        durationMinutes: durationMinutes,
        result: result,
        questions: questions,
      ),
    );
  }

  @override
  List<MapEntry<dynamic, ExamResultHiveModel>> getResults() =>
      _localDataSource.getResults();

  @override
  ExamResultHiveModel? getResult(int key) => _localDataSource.getResult(key);
}
