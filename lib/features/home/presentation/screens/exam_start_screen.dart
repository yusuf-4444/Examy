import 'package:examy_app/core/constants/ui_strings.dart';
import 'package:examy_app/core/theme/app_colors.dart';
import 'package:examy_app/core/theme/app_typography.dart';
import 'package:examy_app/core/widgets/state_view.dart';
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
    final args =
        GoRouterState.of(context).extra
            as ({ExamEntity exam, String subjectName, String subjectIcon})?;

    if (args == null) {
      return Scaffold(
        appBar: AppBar(),
        body: const StateView(title: AppStrings.missingExam),
      );
    }

    final exam = args.exam;

    return Scaffold(
      appBar: AppBar(),
      body: SafeArea(
        top: false,
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Gap(4.h),
                      SubjectHeaderWidget(
                        subjectName: args.subjectName,
                        subjectIcon: args.subjectIcon,
                        durationMinutes: exam.duration,
                      ),
                      Gap(20.h),
                      Divider(height: 1, color: AppColors.rule),
                      Gap(22.h),
                      Text(
                        exam.title,
                        style: AppText.headline.copyWith(fontSize: 26.sp),
                      ),
                      Gap(10.h),
                      Text(
                        '${exam.numberOfQuestions} ${AppStrings.examQuestionsCountText}'
                        '  ·  ${exam.duration} ${AppStrings.examDurationText}',
                        style: AppText.small.copyWith(
                          fontSize: 13.sp,
                          color: AppColors.inkSoft,
                        ),
                      ),
                      Gap(28.h),
                      const InstructionsWidget(items: _instructions),
                      Gap(8.h),
                    ],
                  ),
                ),
              ),
              Gap(12.h),
              SizedBox(
                width: double.infinity,
                height: 52.h,
                child: ElevatedButton(
                  onPressed: () => context.pushNamed(
                    'examQuestions',
                    pathParameters: {'examId': exam.id},
                    extra: exam.duration,
                  ),
                  child: const Text(AppStrings.start),
                ),
              ),
              Gap(16.h),
            ],
          ),
        ),
      ),
    );
  }
}
