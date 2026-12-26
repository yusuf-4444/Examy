import 'package:examy_app/core/constants/ui_strings.dart';
import 'package:examy_app/core/theme/app_colors.dart';
import 'package:examy_app/core/theme/app_typography.dart';
import 'package:examy_app/features/home/domain/entities/exam_entity.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:material_ui/material_ui.dart';

class ExamCardWidget extends StatelessWidget {
  const ExamCardWidget({super.key, required this.exam, this.onTap});

  final ExamEntity exam;
  final void Function()? onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 15.h),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    exam.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: AppText.body.copyWith(
                      fontSize: 15.sp,
                      fontWeight: FontWeight.w600,
                      height: 1.3,
                    ),
                  ),
                  Gap(5.h),
                  Text(
                    '${exam.numberOfQuestions} ${AppStrings.examQuestionsCountText}'
                    '  ·  ${exam.duration} ${AppStrings.examDurationText}',
                    style: AppText.small.copyWith(
                      fontSize: 12.5.sp,
                      color: AppColors.inkSoft,
                    ),
                  ),
                ],
              ),
            ),
            Gap(12.w),
            Icon(Icons.arrow_forward, size: 16.sp, color: AppColors.inkFaint),
          ],
        ),
      ),
    );
  }
}
