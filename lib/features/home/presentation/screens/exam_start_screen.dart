import 'package:examy_app/core/constants/ui_strings.dart';
import 'package:examy_app/core/theme/app_colors.dart';
import 'package:examy_app/features/home/domain/entities/exam_entity.dart';
import 'package:examy_app/features/home/presentation/widgets/instructions_widget.dart';
import 'package:examy_app/features/home/presentation/widgets/subject_header_widget.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class ExamStartScreen extends StatelessWidget {
  const ExamStartScreen({super.key});

  static const List<String> _instructions = [
    AppStrings.instructions1,
    AppStrings.instructions2,
    AppStrings.instructions3,
    AppStrings.instructions4,
  ];

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final args =
        GoRouterState.of(context).extra
            as ({ExamEntity exam, String subjectName, String subjectIcon})?;

    if (args == null) {
      return Scaffold(
        appBar: AppBar(),
        body: Center(
          child: Text(AppStrings.missingExam, style: textTheme.bodyMedium),
        ),
      );
    }

    final currentArgs = args;
    final exam = currentArgs.exam;

    return Scaffold(
      appBar: AppBar(),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Gap(8.h),
                    SubjectHeaderWidget(
                      subjectName: currentArgs.subjectName,
                      subjectIcon: currentArgs.subjectIcon,
                      durationMinutes: exam.duration,
                    ),
                    Gap(20.h),
                    Row(
                      children: [
                        Flexible(
                          child: Text(exam.title, style: textTheme.bodyLarge),
                        ),
                        Gap(8.w),
                        Container(
                          width: 1,
                          height: 18.h,
                          color: AppColors.lightGrey,
                        ),
                        Gap(8.w),
                        Text(
                          '${exam.numberOfQuestions} ${AppStrings.question}',
                          style: textTheme.bodyMedium?.copyWith(
                            color: AppColors.grey,
                          ),
                        ),
                      ],
                    ),
                    Gap(16.h),
                    const Divider(height: 1, color: AppColors.lightGrey),
                    Gap(20.h),
                    const InstructionsWidget(items: _instructions),
                  ],
                ),
              ),
            ),
            Gap(16.h),
            SizedBox(
              width: double.infinity,
              height: 52.h,
              child: ElevatedButton(
                onPressed: () => context.pushNamed(
                  'examQuestions',
                  pathParameters: {'examId': exam.id},
                  extra: exam.duration,
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: AppColors.white,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(26.r),
                  ),
                ),
                child: const Text(AppStrings.start),
              ),
            ),
            Gap(16.h),
          ],
        ),
      ),
    );
  }
}
