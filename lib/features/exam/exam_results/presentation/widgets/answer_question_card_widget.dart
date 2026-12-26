import 'package:examy_app/core/theme/app_colors.dart';
import 'package:examy_app/core/theme/app_typography.dart';
import 'package:examy_app/features/exam/exam_results/data/models/question_result_hive_model.dart';
import 'package:examy_app/features/exam/exam_results/presentation/widgets/answer_option_tile_widget.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:material_ui/material_ui.dart';

class AnswerQuestionCardWidget extends StatelessWidget {
  const AnswerQuestionCardWidget({super.key, required this.row, this.index});

  final QuestionResultHiveModel row;
  final int? index;

  @override
  Widget build(BuildContext context) {
    final answers = row.answerTexts.entries.toList();

    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: AppColors.paperRaised,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: AppColors.ruleSoft),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (index != null) ...[
                Text(
                  index!.toString().padLeft(2, '0'),
                  style: AppText.monoSmall.copyWith(fontSize: 11.sp),
                ),
                Gap(10.w),
              ],
              Expanded(
                child: Text(
                  row.questionText as String? ?? '',
                  style: AppText.question.copyWith(fontSize: 16.sp),
                ),
              ),
            ],
          ),
          Gap(14.h),
          for (var i = 0; i < answers.length; i++) ...[
            if (i > 0) Gap(6.h),
            AnswerOptionTileWidget(
              text: answers[i].value,
              isCorrect: answers[i].key == row.correctAnswer,
              isWrong:
                  answers[i].key == row.userAnswer &&
                  answers[i].key != row.correctAnswer,
            ),
          ],
        ],
      ),
    );
  }
}
