import 'package:examy_app/features/exam/exam_results/data/models/exam_result_hive_model.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'results_state.freezed.dart';

@freezed
sealed class ResultsState with _$ResultsState {
  const factory ResultsState.initial() = Initial;
  const factory ResultsState.loading() = Loading;
  const factory ResultsState.success(
    List<MapEntry<dynamic, ExamResultHiveModel>> results,
  ) = Success;
  const factory ResultsState.error(String message) = ResultsError;
  const factory ResultsState.empty() = Empty;
}
