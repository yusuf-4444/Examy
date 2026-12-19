import 'package:examy_app/core/constants/ui_strings.dart';
import 'package:examy_app/core/theme/app_colors.dart';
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
    final textTheme = Theme.of(context).textTheme;
    return Row(
      children: [
        SubjectIconWidget(icon: subjectIcon, size: 48),
        Gap(12.w),
        Expanded(child: Text(subjectName, style: textTheme.titleLarge)),
        Gap(8.w),
        Text(
          '$durationMinutes ${AppStrings.examDurationText}',
          style: textTheme.bodyMedium?.copyWith(color: AppColors.blue),
        ),
      ],
    );
  }
}
