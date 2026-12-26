import 'package:examy_app/core/constants/ui_strings.dart';
import 'package:examy_app/core/theme/app_colors.dart';
import 'package:examy_app/core/widgets/section_label.dart';
import 'package:examy_app/features/home/domain/entities/exam_entity.dart';
import 'package:examy_app/features/home/presentation/widgets/exam_card_widget.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:material_ui/material_ui.dart';

class ExamGroupWidget extends StatelessWidget {
  const ExamGroupWidget({
    super.key,
    required this.subjectName,
    required this.exams,
    this.onExamTap,
  });

  final String subjectName;
  final List<ExamEntity> exams;
  final void Function(ExamEntity exam)? onExamTap;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionLabel(
          AppStrings.exams,
          trailing: exams.length.toString().padLeft(2, '0'),
        ),
        Gap(4.h),
        for (var index = 0; index < exams.length; index++) ...[
          if (index > 0) Divider(height: 1, color: AppColors.ruleSoft),
          ExamCardWidget(
            exam: exams[index],
            onTap: () => onExamTap?.call(exams[index]),
          ),
        ],
      ],
    );
  }
}
