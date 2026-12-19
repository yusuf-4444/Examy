import 'package:examy_app/features/home/domain/entities/exam_entity.dart';
import 'package:examy_app/features/home/presentation/widgets/exam_card_widget.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:material_ui/material_ui.dart';

class ExamGroupWidget extends StatelessWidget {
  const ExamGroupWidget({
    super.key,
    required this.subjectName,
    required this.subjectIcon,
    required this.exams,
    this.onExamTap,
  });

  final String subjectName;
  final String subjectIcon;
  final List<ExamEntity> exams;
  final void Function(ExamEntity exam)? onExamTap;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(subjectName, style: textTheme.titleLarge),
        Gap(12.h),
        for (final exam in exams) ...[
          ExamCardWidget(
            exam: exam,
            subjectIcon: subjectIcon,
            onTap: () => onExamTap?.call(exam),
          ),
          Gap(12.h),
        ],
      ],
    );
  }
}
