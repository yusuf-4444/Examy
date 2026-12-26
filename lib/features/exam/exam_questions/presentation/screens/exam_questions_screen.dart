import 'package:examy_app/config/router/app_routes.dart';
import 'package:examy_app/core/constants/ui_strings.dart';
import 'package:examy_app/features/exam/exam_questions/domain/entities/exam_score_args.dart';
import 'package:examy_app/features/exam/exam_questions/domain/entities/question_entity.dart';
import 'package:examy_app/features/exam/exam_questions/presentation/cubit/exam_questions_state.dart';
import 'package:examy_app/features/exam/exam_questions/presentation/cubit/exam_questions_view_model.dart';
import 'package:examy_app/features/exam/exam_questions/presentation/widgets/answer_option_widget.dart';
import 'package:examy_app/features/exam/exam_questions/presentation/widgets/next_and_previous_question_widget.dart';
import 'package:examy_app/features/exam/exam_questions/presentation/widgets/question_progress_widget.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class ExamQuestionsScreen extends StatelessWidget {
  const ExamQuestionsScreen({super.key});

  String formatTime(int s) =>
      '${(s ~/ 60).toString().padLeft(2, '0')}:${(s % 60).toString().padLeft(2, '0')}';

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<ExamQuestionsViewModel>();
    void showTimeoutDialog(BuildContext context) {
      final cubit = context.read<ExamQuestionsViewModel>();
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (dialogContext) => PopScope(
          canPop: false,
          child: AlertDialog(
            title: const Text('Time out !!'),
            actions: [
              ElevatedButton(
                onPressed: () {
                  Navigator.of(dialogContext).pop();
                  cubit.submitExam();
                },
                child: const Text('View score'),
              ),
            ],
          ),
        ),
      );
    }

    final textTheme = Theme.of(context).textTheme;
    return MultiBlocListener(
      listeners: [
        BlocListener<ExamQuestionsViewModel, ExamQuestionsState>(
          listenWhen: (prev, curr) =>
              prev.reamaningTime > 0 && curr.reamaningTime == 0,

          listener: (context, state) {
            showTimeoutDialog(context);
          },
        ),
        BlocListener<ExamQuestionsViewModel, ExamQuestionsState>(
          listenWhen: (prev, curr) => prev.resultState != curr.resultState,

          listener: (context, state) {
            final result = state.resultState;
            if (result.data != null) {
              context.pushReplacement(
                AppRoutes.examScore,
                extra: ExamScoreArgs(
                  result: result.data!,
                  examId: state.examId,
                  durationMinutes: state.durationMinutes,
                ),
              );
            } else if (result.errorMessage != null) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(result.errorMessage!),
                  action: SnackBarAction(
                    label: 'Retry',
                    onPressed: cubit.submitExam,
                  ),
                ),
              );
            }
          },
        ),
      ],
      child: Scaffold(
        appBar: AppBar(
          title: Text(AppStrings.exam, style: textTheme.titleLarge),
          actions: [
            Row(
              children: [
                Icon(Icons.timer),
                Gap(8.h),
                BlocSelector<ExamQuestionsViewModel, ExamQuestionsState, int>(
                  selector: (state) {
                    return state.reamaningTime;
                  },
                  builder: (context, reamaningTime) {
                    final color = reamaningTime <= 60
                        ? Colors.red
                        : Colors.green;
                    return Text(
                      formatTime(reamaningTime),
                      style: textTheme.bodyLarge?.copyWith(color: color),
                    );
                  },
                ),
                Gap(16.w),
              ],
            ),
          ],
        ),
        body: BlocBuilder<ExamQuestionsViewModel, ExamQuestionsState>(
          builder: (context, state) {
            final questionState = state.questionsState;
            if (questionState.isLoading) {
              return const Center(child: CircularProgressIndicator());
            }
            if (questionState.errorMessage != null) {
              return Center(child: Text(questionState.errorMessage!));
            }
            final question = state.currentQuestion;
            final selectedKeys = state.answers[question?.id] ?? {};
            final isLoading = state.resultState.isLoading;
            return Stack(
              children: [
                AbsorbPointer(
                  absorbing: isLoading,
                  child: Opacity(
                    opacity: isLoading ? 0.6 : 1,
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16.w),
                      child: Column(
                        children: [
                          Expanded(
                            child: SingleChildScrollView(
                              child: Column(
                                children: [
                                  QuestionProgressWidget(
                                    current: state.currentIndex + 1,
                                    total: state.questions.length,
                                  ),
                                  Gap(32.h),
                                  Text(
                                    question?.text ??
                                        AppStrings
                                            .selectTheCorrectlyPunctuatedSentence,
                                    style: textTheme.bodyLarge,
                                    textAlign: TextAlign.left,
                                  ),
                                  Gap(24.h),
                                  for (final answer
                                      in question?.answers ?? []) ...[
                                    AnswerOptionWidget(
                                      isSelected: selectedKeys.contains(
                                        answer.key,
                                      ),
                                      multiple:
                                          question?.type ==
                                          QuestionType.multipleChoice,
                                      answer: answer.text,
                                      onTap: () => cubit.selectAnswer(
                                        question!.id,
                                        answer.key,
                                      ),
                                    ),
                                    Gap(8.h),
                                  ],
                                ],
                              ),
                            ),
                          ),
                          NextAndPreviousQuestionWidget(
                            isFirst: state.currentIndex == 0,
                            isLast:
                                state.currentIndex ==
                                state.questions.length - 1,
                            canGoNext: selectedKeys.isNotEmpty,
                            onPrevious: () => cubit.previousQuestion(),
                            onNext: () =>
                                state.currentIndex == state.questions.length - 1
                                ? cubit.submitExam()
                                : cubit.nextQuestion(),
                          ),
                          Gap(16.h),
                        ],
                      ),
                    ),
                  ),
                ),
                if (isLoading)
                  const ColoredBox(
                    color: Colors.black26,
                    child: Center(child: CircularProgressIndicator()),
                  ),
              ],
            );
          },
        ),
      ),
    );
  }
}
