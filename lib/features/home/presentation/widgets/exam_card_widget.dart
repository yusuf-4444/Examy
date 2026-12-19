import 'package:examy_app/core/constants/ui_strings.dart';
import 'package:examy_app/core/theme/app_colors.dart';
import 'package:examy_app/features/home/domain/entities/exam_entity.dart';
import 'package:examy_app/features/home/presentation/widgets/subject_icon_widget.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:material_ui/material_ui.dart';

class ExamCardWidget extends StatelessWidget {
  const ExamCardWidget({
    super.key,
    required this.exam,
    required this.subjectIcon,
    this.onTap,
  });

  final ExamEntity exam;
  final String subjectIcon;
  final void Function()? onTap;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Card(
      margin: EdgeInsets.zero,
      elevation: 0,
      color: AppColors.lightBlue,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10.r)),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(10.r),
        child: Padding(
          padding: EdgeInsets.all(12.w),
          child: Row(
            children: [
              SubjectIconWidget(icon: subjectIcon),
              Gap(12.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(exam.title, style: textTheme.bodyLarge),
                    Gap(4.h),
                    Text(
                      '${exam.numberOfQuestions} ${AppStrings.question}',
                      style: textTheme.bodyMedium?.copyWith(
                        color: AppColors.grey,
                      ),
                    ),
                  ],
                ),
              ),
              Gap(8.w),
              Text(
                '${exam.duration} ${AppStrings.examDurationText}',
                style: textTheme.bodyMedium?.copyWith(color: AppColors.blue),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
