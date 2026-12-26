import 'package:examy_app/core/constants/ui_strings.dart';
import 'package:examy_app/core/theme/app_colors.dart';
import 'package:examy_app/core/theme/app_typography.dart';
import 'package:examy_app/features/exam/exam_results/data/models/exam_result_hive_model.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:material_ui/material_ui.dart';

class ResultCardWidget extends StatelessWidget {
  const ResultCardWidget({
    super.key,
    required this.result,
    required this.onTap,
  });

  final ExamResultHiveModel result;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final questionCount = result.correct + result.wrong;

    return Material(
      color: AppColors.paperRaised,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12.r),
        side: const BorderSide(color: AppColors.ruleSoft),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12.r),
        child: Padding(
          padding: EdgeInsets.all(16.w),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (result.subjectName.isNotEmpty) ...[
                      Text(
                        result.subjectName.toUpperCase(),
                        style: AppText.label.copyWith(fontSize: 10.sp),
                      ),
                      Gap(6.h),
                    ],
                    Text(
                      result.examTitle,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: AppText.body.copyWith(
                        fontSize: 15.sp,
                        fontWeight: FontWeight.w600,
                        height: 1.3,
                      ),
                    ),
                    Gap(6.h),
                    Text(
                      '$questionCount ${AppStrings.examQuestionsCountText}'
                      '  ·  ${result.durationMinutes} ${AppStrings.examDurationText}',
                      style: AppText.small.copyWith(
                        fontSize: 12.sp,
                        color: AppColors.inkFaint,
                      ),
                    ),
                  ],
                ),
              ),
              Gap(14.w),
              Container(
                width: 52.r,
                height: 52.r,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColors.ink, width: 1.2),
                ),
                child: Text(
                  '${result.percentage.round()}%',
                  style: AppText.title.copyWith(fontSize: 15.sp),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
