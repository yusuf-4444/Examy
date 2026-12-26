import 'package:examy_app/core/theme/app_colors.dart';
import 'package:examy_app/core/theme/app_typography.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:material_ui/material_ui.dart';

/// Answers are laid out like a printed form: a letter in the gutter and the
/// text on the rule. A circle means one answer, a square means you can pick
/// more than one. Selecting fills the row with ink.
class AnswerOptionWidget extends StatelessWidget {
  const AnswerOptionWidget({
    super.key,
    required this.isSelected,
    required this.multiple,
    required this.answer,
    this.index = 0,
    this.onTap,
  });

  final bool isSelected;
  final bool multiple;
  final String answer;
  final int index;
  final void Function()? onTap;

  @override
  Widget build(BuildContext context) {
    final letter = String.fromCharCode(65 + index);

    return AnimatedContainer(
      duration: const Duration(milliseconds: 140),
      curve: Curves.easeOut,
      decoration: BoxDecoration(
        color: isSelected ? AppColors.ink : Colors.transparent,
        borderRadius: BorderRadius.circular(10.r),
        border: Border.all(color: isSelected ? AppColors.ink : AppColors.rule),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(10.r),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 13.h),
            child: Row(
              children: [
                Container(
                  width: 26.r,
                  height: 26.r,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    shape: multiple ? BoxShape.rectangle : BoxShape.circle,
                    borderRadius: multiple ? BorderRadius.circular(6.r) : null,
                    border: Border.all(
                      color: isSelected ? AppColors.paper : AppColors.rule,
                    ),
                  ),
                  child: Text(
                    letter,
                    style: AppText.mono.copyWith(
                      fontSize: 12.sp,
                      color: isSelected ? AppColors.paper : AppColors.inkSoft,
                    ),
                  ),
                ),
                Gap(12.w),
                Expanded(
                  child: Text(
                    answer,
                    style: AppText.body.copyWith(
                      fontSize: 14.5.sp,
                      height: 1.35,
                      color: isSelected ? AppColors.paper : AppColors.ink,
                    ),
                  ),
                ),
                if (isSelected) ...[
                  Gap(8.w),
                  Icon(Icons.check, size: 16.sp, color: AppColors.paper),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
