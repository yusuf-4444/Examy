import 'package:examy_app/config/router/app_routes.dart';
import 'package:examy_app/core/constants/ui_strings.dart';
import 'package:examy_app/core/theme/app_colors.dart';
import 'package:examy_app/core/theme/app_typography.dart';
import 'package:examy_app/features/exam/exam_questions/domain/entities/exam_score_args.dart';
import 'package:examy_app/features/exam/exam_questions/domain/entities/question_entity.dart';
import 'package:examy_app/features/exam/exam_questions/presentation/cubit/exam_questions_state.dart';
import 'package:examy_app/features/exam/exam_questions/presentation/cubit/exam_questions_view_model.dart';
import 'package:examy_app/features/exam/exam_questions/presentation/widgets/answer_option_widget.dart';
import 'package:examy_app/features/exam/exam_questions/presentation/widgets/exam_timer_chip.dart';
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
          title: Text(
            AppStrings.exam,
            style: AppText.title.copyWith(fontSize: 19.sp),
          ),
          actions: [
            Padding(
              padding: EdgeInsets.only(right: 20.w),
              child: Center(
                child:
                    BlocSelector<
                      ExamQuestionsViewModel,
                      ExamQuestionsState,
                      int
                    >(
                      selector: (state) => state.reamaningTime,
                      builder: (context, reamaningTime) => ExamTimerChip(
                        label: formatTime(reamaningTime),
                        urgent: reamaningTime <= 60,
                      ),
                    ),
              ),
            ),
          ],
        ),
        body: SafeArea(
          top: false,
          child: BlocBuilder<ExamQuestionsViewModel, ExamQuestionsState>(
            builder: (context, state) {
              final questionState = state.questionsState;
              if (questionState.isLoading) {
                return Center(
                  child: SizedBox(
                    width: 22.w,
                    height: 22.w,
                    child: const CircularProgressIndicator(
                      strokeWidth: 2,
                      color: AppColors.ink,
                    ),
                  ),
                );
              }
              if (questionState.errorMessage != null) {
                return Center(
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 24.w),
                    child: Text(
                      questionState.errorMessage!,
                      textAlign: TextAlign.center,
                      style: AppText.small,
                    ),
                  ),
                );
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
                      child: Column(
                        children: [
                          Expanded(
                            child: SingleChildScrollView(
                              padding: EdgeInsets.fromLTRB(20.w, 4.h, 20.w, 0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  QuestionProgressWidget(
                                    current: state.currentIndex + 1,
                                    total: state.questions.length,
                                  ),
                                  Gap(22.h),
                                  Text(
                                    question?.text ??
                                        AppStrings
                                            .selectTheCorrectlyPunctuatedSentence,
                                    style: AppText.question,
                                  ),
                                  Gap(22.h),
                                  for (
                                    var index = 0;
                                    index < (question?.answers.length ?? 0);
                                    index++
                                  ) ...[
                                    AnswerOptionWidget(
                                      index: index,
                                      isSelected: selectedKeys.contains(
                                        question!.answers[index].key,
                                      ),
                                      multiple:
                                          question.type ==
                                          QuestionType.multipleChoice,
                                      answer: question.answers[index].text,
                                      onTap: () => cubit.selectAnswer(
                                        question.id,
                                        question.answers[index].key,
                                      ),
                                    ),
                                    Gap(10.h),
                                  ],
                                  Gap(4.h),
                                ],
                              ),
                            ),
                          ),
                          Container(
                            padding: EdgeInsets.fromLTRB(
                              20.w,
                              12.h,
                              20.w,
                              12.h,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.paper,
                              border: Border(
                                top: BorderSide(color: AppColors.rule),
                              ),
                            ),
                            child: NextAndPreviousQuestionWidget(
                              isFirst: state.currentIndex == 0,
                              isLast:
                                  state.currentIndex ==
                                  state.questions.length - 1,
                              canGoNext: selectedKeys.isNotEmpty,
                              onPrevious: () => cubit.previousQuestion(),
                              onNext: () =>
                                  state.currentIndex ==
                                      state.questions.length - 1
                                  ? cubit.submitExam()
                                  : cubit.nextQuestion(),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  if (isLoading)
                    ColoredBox(
                      color: AppColors.ink.withValues(alpha: 0.15),
                      child: const Center(child: CircularProgressIndicator()),
                    ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
