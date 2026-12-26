import 'package:examy_app/core/constants/ui_strings.dart';
import 'package:examy_app/core/theme/app_typography.dart';
import 'package:examy_app/features/home/presentation/widgets/subject_icon_widget.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:material_ui/material_ui.dart';

class SubjectHeaderWidget extends StatelessWidget {
  const SubjectHeaderWidget({
    super.key,
    required this.subjectName,
    required this.subjectIcon,
    required this.durationMinutes,
  });

  final String subjectName;
  final String subjectIcon;
  final int durationMinutes;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        SubjectIconWidget(icon: subjectIcon, size: 42),
        Gap(12.w),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                subjectName,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppText.title.copyWith(fontSize: 19.sp),
              ),
              Gap(4.h),
              Text(
                '$durationMinutes ${AppStrings.examDurationText}'.toUpperCase(),
                style: AppText.label.copyWith(fontSize: 10.sp),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
