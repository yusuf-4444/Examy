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
    final textTheme = Theme.of(context).textTheme;
    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(title: Text('Exam score', style: textTheme.titleLarge)),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Gap(24.h),
            Text('Your score', style: textTheme.bodyLarge),
            Gap(24.h),
            Row(
              children: [
                ScoreCircleWidget(percentage: args.result.percentage),
                Gap(32.w),
                Expanded(
                  child: Column(
                    children: [
                      ScoreResultWidget(
                        label: 'Correct',
                        value: args.result.correct,
                        color: colors.primary,
                      ),
                      Gap(12.h),
                      ScoreResultWidget(
                        label: 'Incorrect',
                        value: args.result.wrong,
                        color: colors.error,
                      ),
                    ],
                  ),
                ),
              ],
            ),
            Gap(48.h),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  context.pushNamed('examAnswers');
                },
                child: const Text('Show results'),
              ),
            ),
            Gap(12.h),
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
    );
  }
}
