import 'package:examy_app/core/theme/app_colors.dart';
import 'package:examy_app/core/theme/app_typography.dart';
import 'package:examy_app/core/widgets/wordmark.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:material_ui/material_ui.dart';

class AuthHeader extends StatelessWidget {
  const AuthHeader({super.key, required this.title, this.subtitle, this.note});

  final String title;
  final String? subtitle;
  final Widget? note;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Gap(20.h),
        const Wordmark(size: 20),
        Gap(34.h),
        Text(title, style: AppText.headline),
        if (subtitle != null) ...[
          Gap(10.h),
          Text(
            subtitle!,
            style: AppText.small.copyWith(
              fontSize: 14.sp,
              height: 1.5,
              color: AppColors.inkSoft,
            ),
          ),
        ],
        if (note != null) ...[Gap(18.h), note!],
        Gap(28.h),
      ],
    );
  }
}

/// The password rules, set as a note on the page rather than as a warning.
class AuthNote extends StatelessWidget {
  const AuthNote({super.key, required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 12.h),
      decoration: BoxDecoration(
        color: AppColors.paperTint,
        borderRadius: BorderRadius.circular(8.r),
        border: Border(left: BorderSide(color: AppColors.ink, width: 2)),
      ),
      child: Text(
        text,
        style: AppText.small.copyWith(fontSize: 12.5.sp, height: 1.45),
      ),
    );
  }
}
