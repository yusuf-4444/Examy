import 'package:examy_app/core/theme/app_colors.dart';
import 'package:examy_app/features/exam/exam_results/presentation/widgets/answer_option_tile_widget.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:material_ui/material_ui.dart';

class AnswerQuestionCardWidget extends StatelessWidget {
  const AnswerQuestionCardWidget({super.key, required this.row});

  final Map<String, dynamic> row;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final answerTexts = (row['answerTexts'] as Map<String, dynamic>?) ?? {};
    final correctAnswer = row['correctAnswer'] as String? ?? '';
    final userAnswer = row['userAnswer'] as String? ?? '';
    final answers = answerTexts.entries.toList();

    return Container(
      padding: EdgeInsets.all(12.w),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: const Color(0xFFE8E7E7)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            row['questionText'] as String? ?? '',
            style: textTheme.bodyMedium,
          ),
          Gap(12.h),
          for (var index = 0; index < answers.length; index++) ...[
            if (index > 0) Gap(8.h),
            AnswerOptionTileWidget(
              text: answers[index].value as String,
              isCorrect: answers[index].key == correctAnswer,
              isWrong:
                  answers[index].key == userAnswer &&
                  answers[index].key != correctAnswer,
            ),
          ],
        ],
      ),
    );
  }
}
