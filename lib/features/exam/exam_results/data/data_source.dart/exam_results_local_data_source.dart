import 'package:examy_app/features/exam/exam_results/data/models/exam_result_hive_model.dart';

abstract interface class ExamResultsLocalDataSource {
  Future<void> saveResult(ExamResultHiveModel result);
  List<MapEntry<dynamic, ExamResultHiveModel>> getResults();
  ExamResultHiveModel? getResult(int key);
}
