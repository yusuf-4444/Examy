import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:examy_app/config/base_response/base_response.dart';
import 'package:examy_app/config/base_state/base_state.dart';
import 'package:examy_app/features/exam/exam_questions/domain/entities/check_answers_request_entity.dart';
import 'package:examy_app/features/exam/exam_questions/domain/entities/exam_result_entity.dart';
import 'package:examy_app/features/exam/exam_questions/domain/entities/question_entity.dart';
import 'package:examy_app/features/exam/exam_questions/domain/entities/submitted_answer_entity.dart';
import 'package:examy_app/features/exam/exam_questions/domain/usecase/check_answers_usecase.dart';
import 'package:examy_app/features/exam/exam_questions/domain/usecase/exam_questions_usecase.dart';
import 'package:examy_app/features/exam/exam_questions/presentation/cubit/exam_questions_state.dart';
import 'package:examy_app/features/exam/exam_results/domain/usecase/exam_results_usecae.dart';
import 'package:injectable/injectable.dart';
import 'package:material_ui/material_ui.dart';

@Injectable()
class ExamQuestionsViewModel extends Cubit<ExamQuestionsState> {
  final ExamQuestionsUsecase examQuestionsUsecase;
  final CheckAnswersUsecase checkAnswersUsecase;
  final ExamResultsUsecase examResultsUsecase;

  ExamQuestionsViewModel(
    this.examQuestionsUsecase,
    this.checkAnswersUsecase,
    this.examResultsUsecase,
  ) : super(const ExamQuestionsState());

  Timer? _timer;
  int _totalSeconds = 0;

  Future<void> getQuestions(String examId) async {
    emit(state.copyWith(questionsState: BaseState(isLoading: true)));
    final response = await examQuestionsUsecase.getExamQuestions(examId);

    switch (response) {
      case SuccessBaseResponse<List<QuestionEntity>>():
        emit(
          state.copyWith(
            questionsState: state.questionsState.copyWith(
              data: response.data,
              isLoading: false,
              errorMessage: null,
            ),
          ),
        );
      case ErrorBaseResponse<List<QuestionEntity>>(:final errMessage):
        emit(
          state.copyWith(
            questionsState: state.questionsState.copyWith(
              errorMessage: errMessage,
              isLoading: false,
            ),
          ),
        );
    }
  }

  void selectAnswer(String questionId, String answerKey) {
    final question = state.questions.firstOrNull;
    final newAnswers = Map<String, Set<String>>.from(state.answers);

    if (question?.type == QuestionType.singleChoice) {
      newAnswers[questionId] = {answerKey};
    } else {
      final current = Set<String>.from(newAnswers[questionId] ?? {});
      if (current.contains(answerKey)) {
        current.remove(answerKey);
      } else {
        current.add(answerKey);
      }
      newAnswers[questionId] = current;
    }
    emit(state.copyWith(answers: newAnswers));
  }

  void nextQuestion() {
    if (state.currentIndex < state.questions.length - 1) {
      emit(state.copyWith(currentIndex: state.currentIndex + 1));
    }
  }

  void previousQuestion() {
    if (state.currentIndex > 0) {
      emit(state.copyWith(currentIndex: state.currentIndex - 1));
    }
  }

  Future<void> startExam(String examId, int durationMinutes) async {
    _totalSeconds = durationMinutes * 60;
    emit(state.copyWith(examId: examId, durationMinutes: durationMinutes));
    await getQuestions(examId);
    if (isClosed || state.questionsState.errorMessage != null) return;
    _startTimer();
  }

  void _startTimer() {
    emit(state.copyWith(reamaningTime: _totalSeconds));
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      final next = state.reamaningTime - 1;
      if (next <= 0) {
        _timer?.cancel();
        emit(state.copyWith(reamaningTime: 0, isSubmitting: true));
      } else {
        emit(state.copyWith(reamaningTime: next));
      }
    });
  }

  Future<void> submitExam() async {
    if (state.resultState.isLoading) return;
    _timer?.cancel();
    emit(
      state.copyWith(resultState: state.resultState.copyWith(isLoading: true)),
    );

    final request = CheckAnswersRequestEntity(
      answers: state.answers.entries
          .where((entry) => entry.value.isNotEmpty)
          .map(
            (entry) => SubmittedAnswerEntity(
              questionId: entry.key,
              selectedAnswer: entry.value.first,
            ),
          )
          .toList(),
      time: _totalSeconds - state.reamaningTime,
      totalQuestions: state.questions.length,
    );
    final response = await checkAnswersUsecase.checkAnswers(request);
    switch (response) {
      case SuccessBaseResponse<ExamResultEntity>():
        try {
          await examResultsUsecase.saveResult(
            examId: state.examId,
            durationMinutes: state.durationMinutes,
            result: response.data,
            questions: state.questions,
          );
        } catch (e) {
          debugPrint('Error saving result: $e');
        }

        emit(
          state.copyWith(
            resultState: state.resultState.copyWith(
              data: response.data,
              isLoading: false,
              errorMessage: null,
            ),
          ),
        );
      case ErrorBaseResponse<ExamResultEntity>(:final errMessage):
        emit(
          state.copyWith(
            resultState: state.resultState.copyWith(
              errorMessage: errMessage,
              isLoading: false,
            ),
          ),
        );
    }
  }

  @override
  Future<void> close() {
    _timer?.cancel();
    return super.close();
  }
}
