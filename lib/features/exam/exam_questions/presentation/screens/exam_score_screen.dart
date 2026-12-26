import 'package:examy_app/core/theme/app_colors.dart';
import 'package:examy_app/core/widgets/section_label.dart';
import 'package:examy_app/features/exam/exam_questions/domain/entities/exam_score_args.dart';
import 'package:examy_app/features/exam/exam_questions/presentation/widgets/score_circle_widget.dart';
import 'package:examy_app/features/exam/exam_questions/presentation/widgets/score_result_widget.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class ExamScoreScreen extends StatelessWidget {
  const ExamScoreScreen({super.key, required this.args});

  final ExamScoreArgs args;

  @override
  Widget build(BuildContext context) {
    final result = args.result;
    return Scaffold(
      appBar: AppBar(),
      body: SafeArea(
        top: false,
        child: Padding(
          padding: EdgeInsets.fromLTRB(20.w, 4.h, 20.w, 16.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SectionLabel('Your score'),
              Expanded(
                child: Center(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      ScoreCircleWidget(percentage: result.percentage),
                      Gap(28.w),
                      Expanded(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            ScoreResultWidget(
                              label: 'Correct',
                              value: result.correct,
                              color: AppColors.ink,
                            ),
                            Divider(height: 24.h, color: AppColors.ruleSoft),
                            ScoreResultWidget(
                              label: 'Incorrect',
                              value: result.wrong,
                              color: AppColors.accent,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Gap(8.h),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () => context.pushNamed('examAnswers'),
                  child: const Text('Show results'),
                ),
              ),
              Gap(10.h),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton(
                  onPressed: () {
                    context.pushReplacementNamed(
                      'examQuestions',
                      pathParameters: {'examId': args.examId.toString()},
                      extra: args.durationMinutes,
                    );
                  },
                  child: const Text('Start again'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
