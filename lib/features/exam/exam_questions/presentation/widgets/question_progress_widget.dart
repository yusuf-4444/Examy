import 'package:examy_app/core/theme/app_colors.dart';
import 'package:examy_app/core/theme/app_typography.dart';
import 'package:examy_app/core/constants/ui_strings.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:material_ui/material_ui.dart';

/// One tick per question instead of a percentage bar, so the whole exam fits in
/// a single line and the student can see how far they are without reading.
class QuestionProgressWidget extends StatelessWidget {
  const QuestionProgressWidget({
    super.key,
    required this.current,
    required this.total,
  });

  final int current;
  final int total;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.baseline,
          textBaseline: TextBaseline.alphabetic,
          children: [
            Text(AppStrings.question.toUpperCase(), style: AppText.label),
            Gap(8.w),
            Text(
              current.toString().padLeft(2, '0'),
              style: AppText.mono.copyWith(fontSize: 13.sp),
            ),
            Gap(2.w),
            Text(
              '/ ${total.toString().padLeft(2, '0')}',
              style: AppText.mono.copyWith(
                fontSize: 13.sp,
                color: AppColors.inkFaint,
              ),
            ),
          ],
        ),
        Gap(10.h),
        if (total <= 14)
          Row(
            spacing: 4.w,
            children: [
              for (var index = 0; index < total; index++)
                Expanded(
                  child: Container(
                    height: 3.h,
                    decoration: BoxDecoration(
                      color: index < current
                          ? AppColors.ink
                          : AppColors.ruleSoft,
                      borderRadius: BorderRadius.circular(2.r),
                    ),
                  ),
                ),
            ],
          )
        else
          ClipRRect(
            borderRadius: BorderRadius.circular(2.r),
            child: LinearProgressIndicator(
              value: total == 0 ? 0 : current / total,
              minHeight: 3.h,
              color: AppColors.ink,
              backgroundColor: AppColors.ruleSoft,
            ),
          ),
      ],
    );
  }
}
