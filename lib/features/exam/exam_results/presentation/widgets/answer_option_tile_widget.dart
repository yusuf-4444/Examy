import 'package:examy_app/core/theme/app_colors.dart';
import 'package:examy_app/core/theme/app_typography.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:material_ui/material_ui.dart';

/// In review, the right answer keeps a green edge and a wrong pick keeps a red
/// one, the way a marked paper is returned.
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
    final Color background;
    final Color edge;
    final IconData icon;

    if (isCorrect) {
      background = AppColors.correctTint;
      edge = AppColors.correct;
      icon = Icons.check;
    } else if (isWrong) {
      background = AppColors.wrongTint;
      edge = AppColors.wrong;
      icon = Icons.close;
    } else {
      background = Colors.transparent;
      edge = AppColors.ruleSoft;
      icon = Icons.remove;
    }

    return Container(
      padding: EdgeInsets.fromLTRB(12.w, 11.h, 12.w, 11.h),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(4.r),
        border: Border(left: BorderSide(color: edge, width: 2)),
      ),
      child: Row(
        children: [
          Icon(icon, size: 15.sp, color: edge),
          Gap(10.w),
          Expanded(
            child: Text(
              text,
              style: AppText.body.copyWith(fontSize: 13.5.sp, height: 1.35),
            ),
          ),
        ],
      ),
    );
  }
}
