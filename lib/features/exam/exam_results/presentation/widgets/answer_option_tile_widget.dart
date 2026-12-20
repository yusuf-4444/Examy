import 'package:examy_app/core/theme/app_colors.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:material_ui/material_ui.dart';

class AnswerOptionTileWidget extends StatelessWidget {
  const AnswerOptionTileWidget({
    super.key,
    required this.text,
    required this.isCorrect,
    required this.isWrong,
  });

  final String text;
  final bool isCorrect;
  final bool isWrong;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    final Color background;
    final Color border;
    final Color iconColor;
    final IconData icon;

    if (isCorrect) {
      background = AppColors.correctBackground;
      border = AppColors.correct;
      iconColor = AppColors.correct;
      icon = Icons.check_circle;
    } else if (isWrong) {
      background = AppColors.wrongBackground;
      border = AppColors.error;
      iconColor = AppColors.error;
      icon = Icons.cancel;
    } else {
      background = AppColors.lightBlue;
      border = AppColors.lightBlue;
      iconColor = AppColors.grey;
      icon = Icons.radio_button_unchecked;
    }

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(8.r),
        border: Border.all(color: border),
      ),
      child: Row(
        children: [
          Icon(icon, size: 18.sp, color: iconColor),
          Gap(8.w),
          Expanded(child: Text(text, style: textTheme.bodyMedium)),
        ],
      ),
    );
  }
}
