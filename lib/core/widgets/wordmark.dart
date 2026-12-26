import 'package:examy_app/core/theme/app_colors.dart';
import 'package:examy_app/core/theme/app_typography.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:material_ui/material_ui.dart';

/// The app has no logo image, so the name is the logo: set in the display
/// serif and closed with a small red square, like a full stop on a form.
class Wordmark extends StatelessWidget {
  const Wordmark({super.key, this.size = 22, this.color});

  final double size;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final ink = color ?? AppColors.ink;
    return Row(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Examy',
          style: TextStyle(
            fontFamily: AppFonts.display,
            fontSize: size.sp,
            fontWeight: FontWeight.w600,
            height: 1,
            letterSpacing: -0.3,
            color: ink,
          ),
        ),
        Gap(2.w),
        Container(
          width: size * 0.17,
          height: size * 0.17,
          margin: EdgeInsets.only(top: size * 0.13),
          decoration: const BoxDecoration(color: AppColors.accent),
        ),
      ],
    );
  }
}
