import 'package:examy_app/features/exam/exam_results/data/data_source.dart/exam_results_local_data_source.dart';
import 'package:examy_app/features/exam/exam_results/data/models/exam_result_hive_model.dart';
import 'package:hive_ce_flutter/hive_flutter.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: ExamResultsLocalDataSource)
class ExamResultsLocalDataSourceImpl implements ExamResultsLocalDataSource {
  final Box<ExamResultHiveModel> _box;

  ExamResultsLocalDataSourceImpl(this._box);

  @override
  Future<void> saveResult(ExamResultHiveModel result) => _box.add(result);

  @override
  List<MapEntry<dynamic, ExamResultHiveModel>> getResults() =>
      _box.toMap().entries.toList().reversed.toList();

  @override
  ExamResultHiveModel? getResult(int key) => _box.get(key);
}
