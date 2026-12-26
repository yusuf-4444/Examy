import 'package:examy_app/config/base_state/base_state.dart';
import 'package:examy_app/features/exam/exam_questions/domain/entities/exam_result_entity.dart';
import 'package:examy_app/features/exam/exam_questions/domain/entities/question_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'exam_questions_state.freezed.dart';

@freezed
abstract class ExamQuestionsState with _$ExamQuestionsState {
  const ExamQuestionsState._();
  const factory ExamQuestionsState({
    @Default(BaseState<List<QuestionEntity>>())
    BaseState<List<QuestionEntity>> questionsState,
    @Default(0) int currentIndex,
    @Default({}) Map<String, Set<String>> answers,
    @Default(0) int reamaningTime,
    @Default(false) bool isSubmitting,
    @Default(BaseState<ExamResultEntity>())
    BaseState<ExamResultEntity> resultState,
    @Default("") String examId,
    @Default(0) int durationMinutes,
  }) = _ExamQuestionsState;

  List<QuestionEntity> get questions => questionsState.data ?? [];

  QuestionEntity? get currentQuestion =>
      currentIndex < questions.length ? questions[currentIndex] : null;
}
