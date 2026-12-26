import 'package:examy_app/core/theme/app_colors.dart';
import 'package:examy_app/core/theme/app_typography.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:material_ui/material_ui.dart';

/// Empty, error and "nothing here yet" states share one layout: a short line in
/// the display serif, a quieter explanation, and at most one action.
class StateView extends StatelessWidget {
  const StateView({
    super.key,
    required this.title,
    this.message,
    this.actionLabel,
    this.onAction,
  });

  final String title;
  final String? message;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 32.w, vertical: 24.h),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              title,
              textAlign: TextAlign.center,
              style: AppText.title.copyWith(fontSize: 19.sp),
            ),
            if (message != null) ...[
              Gap(8.h),
              Text(
                message!,
                textAlign: TextAlign.center,
                style: AppText.small.copyWith(color: AppColors.inkSoft),
              ),
            ],
            if (actionLabel != null && onAction != null) ...[
              Gap(18.h),
              OutlinedButton(
                onPressed: onAction,
                style: OutlinedButton.styleFrom(
                  minimumSize: Size(0, 44.h),
                  padding: EdgeInsets.symmetric(horizontal: 22.w),
                ),
                child: Text(actionLabel!),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
