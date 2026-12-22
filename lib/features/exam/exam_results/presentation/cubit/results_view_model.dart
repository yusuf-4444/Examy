import 'package:bloc/bloc.dart';
import 'package:examy_app/features/exam/exam_results/domain/usecase/exam_results_usecae.dart';
import 'package:examy_app/features/exam/exam_results/presentation/cubit/results_intent.dart';
import 'package:examy_app/features/exam/exam_results/presentation/cubit/results_state.dart';
import 'package:injectable/injectable.dart';

@injectable
class ResultsViewModel extends Cubit<ResultsState> {
  final ExamResultsUsecase _usecase;

  ResultsViewModel(this._usecase) : super(const ResultsState.initial()) {
    load();
  }

  void handleIntent(ResultsIntent intent) {
    if (intent is LoadResults) {
      load();
    }
  }

  Future<void> load() async {
    emit(const ResultsState.loading());
    try {
      final results = _usecase.getResults();
      if (results.isEmpty) {
        emit(const ResultsState.empty());
      } else {
        emit(ResultsState.success(results));
      }
    } catch (e) {
      emit(ResultsState.error(e.toString()));
    }
  }
}
