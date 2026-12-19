import 'package:examy_app/config/base_state/base_state.dart';
import 'package:examy_app/features/home/domain/entities/subject_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'subjects_state.freezed.dart';

@freezed
abstract class SubjectsState with _$SubjectsState {
  const SubjectsState._();

  const factory SubjectsState({
    @Default(BaseState<List<SubjectEntity>>())
    BaseState<List<SubjectEntity>> subjectsState,
    @Default("") String query,
  }) = _SubjectsState;

  List<SubjectEntity> get subjects => subjectsState.data ?? [];

}
