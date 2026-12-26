import 'package:examy_app/core/theme/app_colors.dart';
import 'package:examy_app/core/theme/app_typography.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:material_ui/material_ui.dart';

/// A section label followed by a hairline that runs to the edge of the page.
/// It is the one repeated ornament in the app, borrowed from printed forms.
class SectionLabel extends StatelessWidget {
  const SectionLabel(this.text, {super.key, this.trailing});

  final String text;
  final String? trailing;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(text.toUpperCase(), style: AppText.label),
        if (trailing != null) ...[
          Gap(8.w),
          Text(
            trailing!,
            style: AppText.label.copyWith(color: AppColors.inkFaint),
          ),
        ],
        Gap(10.w),
        Expanded(child: Container(height: 1, color: AppColors.rule)),
      ],
    );
  }
}
