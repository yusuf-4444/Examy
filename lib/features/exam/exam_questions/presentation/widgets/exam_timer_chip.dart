import 'package:examy_app/core/theme/app_colors.dart';
import 'package:examy_app/core/theme/app_typography.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:material_ui/material_ui.dart';

/// The clock lives in the app bar as a small stamped chip. It only changes
/// colour in the last minute, so red still means something.
class ExamTimerChip extends StatelessWidget {
  const ExamTimerChip({super.key, required this.label, required this.urgent});

  final String label;
  final bool urgent;

  @override
  Widget build(BuildContext context) {
    final color = urgent ? AppColors.accent : AppColors.inkSoft;

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 6.h),
      decoration: BoxDecoration(
        color: urgent ? AppColors.accentTint : Colors.transparent,
        borderRadius: BorderRadius.circular(6.r),
        border: Border.all(color: urgent ? AppColors.accent : AppColors.rule),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.timer_outlined, size: 14.sp, color: color),
          Gap(6.w),
          Text(
            label,
            style: AppText.mono.copyWith(
              fontSize: 13.sp,
              color: urgent ? AppColors.accent : AppColors.ink,
            ),
          ),
        ],
      ),
    );
  }
}
