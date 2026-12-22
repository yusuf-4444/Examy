import 'package:examy_app/config/base_state/base_state.dart';
import 'package:examy_app/features/home/domain/entities/exam_entity.dart';
import 'package:examy_app/features/home/domain/entities/subject_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'exams_state.freezed.dart';

@freezed
abstract class ExamsState with _$ExamsState {
  const ExamsState._();
  const factory ExamsState({
    @Default(BaseState<List<ExamEntity>>())
    BaseState<List<ExamEntity>> examsState,
    SubjectEntity? selectedSubject,
  }) = _ExamsState;

  List<ExamEntity> get exams => examsState.data ?? [];
  String get subjectName => selectedSubject?.name ?? '';
}
