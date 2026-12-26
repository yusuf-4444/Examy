import 'package:examy_app/core/constants/ui_strings.dart';
import 'package:examy_app/core/theme/app_colors.dart';
import 'package:examy_app/core/theme/app_typography.dart';
import 'package:examy_app/core/widgets/section_label.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:material_ui/material_ui.dart';

class InstructionsWidget extends StatelessWidget {
  const InstructionsWidget({super.key, required this.items});

  final List<String> items;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionLabel(AppStrings.instructions),
        Gap(16.h),
        for (var index = 0; index < items.length; index++)
          Padding(
            padding: EdgeInsets.only(bottom: 12.h),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  width: 24.w,
                  child: Text(
                    (index + 1).toString().padLeft(2, '0'),
                    style: AppText.monoSmall.copyWith(
                      fontSize: 11.sp,
                      color: AppColors.inkFaint,
                    ),
                  ),
                ),
                Expanded(
                  child: Text(
                    items[index],
                    style: AppText.body.copyWith(
                      fontSize: 14.5.sp,
                      height: 1.5,
                      color: AppColors.inkSoft,
                    ),
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }
}
