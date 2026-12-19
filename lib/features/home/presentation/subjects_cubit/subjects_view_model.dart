import 'package:bloc/bloc.dart';
import 'package:examy_app/config/base_response/base_response.dart';
import 'package:examy_app/config/base_state/base_state.dart';
import 'package:examy_app/features/home/domain/entities/subject_entity.dart';
import 'package:examy_app/features/home/domain/usecase/get_subjects_usecase.dart';
import 'package:examy_app/features/home/presentation/subjects_cubit/subjects_state.dart';
import 'package:injectable/injectable.dart';

@injectable
class SubjectsViewModel extends Cubit<SubjectsState> {
  final GetSubjectsUsecase getSubjectsUsecase;
  SubjectsViewModel(this.getSubjectsUsecase) : super(const SubjectsState());

  Future<void> getSubjects() async {
    emit(state.copyWith(subjectsState: const BaseState(isLoading: true)));
    final response = await getSubjectsUsecase();
    if (isClosed) return;
    switch (response) {
      case SuccessBaseResponse<List<SubjectEntity>>():
        emit(
          state.copyWith(
            subjectsState: BaseState(data: response.data, isLoading: false),
          ),
        );
      case ErrorBaseResponse<List<SubjectEntity>>():
        emit(
          state.copyWith(
            subjectsState: BaseState(
              errorMessage: response.errMessage,
              isLoading: false,
            ),
          ),
        );
    }
  }

  void search(String value) {
    emit(state.copyWith(query: value));
  }
}
