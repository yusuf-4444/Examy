import 'package:bloc/bloc.dart';
import 'package:examy_app/config/base_response/base_response.dart';
import 'package:examy_app/config/base_state/base_state.dart';
import 'package:examy_app/features/home/domain/entities/exam_entity.dart';
import 'package:examy_app/features/home/domain/entities/subject_entity.dart';
import 'package:examy_app/features/home/domain/usecase/get_exams_usecase.dart';
import 'package:examy_app/features/home/presentation/exams_cubit/exams_intent.dart';
import 'package:examy_app/features/home/presentation/exams_cubit/exams_state.dart';
import 'package:injectable/injectable.dart';

@injectable
class ExamsViewModel extends Cubit<ExamsState> {
  final GetExamsUsecase getExamsUsecase;
  ExamsViewModel(this.getExamsUsecase) : super(const ExamsState());

  Future<void> handleIntent(ExamsIntent intent) async {
    switch (intent) {
      case LoadExams(:final subject):
        await _load(subject);
      case RetryExams():
        await _retry();
    }
  }

  Future<void> _load(SubjectEntity subject) async {
    emit(
      state.copyWith(
        selectedSubject: subject,
        examsState: const BaseState(isLoading: true),
      ),
    );
    final response = await getExamsUsecase(subject.id);
    if (isClosed) return;
    switch (response) {
      case SuccessBaseResponse<List<ExamEntity>>():
        emit(
          state.copyWith(
            examsState: BaseState(data: response.data, isLoading: false),
          ),
        );
      case ErrorBaseResponse<List<ExamEntity>>():
        emit(
          state.copyWith(
            examsState: BaseState(
              errorMessage: response.errMessage,
              isLoading: false,
            ),
          ),
        );
    }
  }

  Future<void> _retry() async {
    final subject = state.selectedSubject;
    if (subject == null) return;
    await _load(subject);
  }
}
