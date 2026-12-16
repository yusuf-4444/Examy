import 'dart:convert';

import 'package:examy_app/config/di/di.dart';
import 'package:examy_app/core/theme/app_colors.dart';
import 'package:examy_app/features/exam/exam_results/data/models/exam_result_hive_model.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:hive_ce/hive_ce.dart';
import 'package:material_ui/material_ui.dart';

const Color _correct = Color(0xFF2E7D32);
const Color _correctBackground = Color(0xFFE8F5E9);
const Color _wrongBackground = Color(0xFFFDECEC);

class ExamAnswersScreen extends StatelessWidget {
  const ExamAnswersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final box = getIt<Box<ExamResultHiveModel>>();
    final result = box.isEmpty ? null : box.values.last;

    final rows = result == null
        ? <Map<String, dynamic>>[]
        : (jsonDecode(result.questionJson) as List)
              .cast<Map<String, dynamic>>();

    return Scaffold(
      appBar: AppBar(title: Text('Answers', style: textTheme.titleLarge)),
      body: rows.isEmpty
          ? const Center(child: Text('No answers yet'))
          : ListView.separated(
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
              itemCount: rows.length,
              separatorBuilder: (context, index) => const Divider(height: 1),
              itemBuilder: (context, index) => _QuestionCard(row: rows[index]),
            ),
    );
  }
}

class _QuestionCard extends StatelessWidget {
  const _QuestionCard({required this.row});

  final Map<String, dynamic> row;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final answerTexts = (row['answerTexts'] as Map<String, dynamic>?) ?? {};
    final correctAnswer = row['correctAnswer'] as String? ?? '';
    final userAnswer = row['userAnswer'] as String? ?? '';

    return Padding(
      padding: EdgeInsets.symmetric(vertical: 16.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            row['questionText'] as String? ?? '',
            style: textTheme.bodyMedium,
          ),
          Gap(12.h),
          for (final answer in answerTexts.entries) ...[
            _AnswerTile(
              text: answer.value as String,
              isCorrect: answer.key == correctAnswer,
              isWrong: answer.key == userAnswer && answer.key != correctAnswer,
            ),
            Gap(8.h),
          ],
        ],
      ),
    );
  }
}

class _AnswerTile extends StatelessWidget {
  const _AnswerTile({
    required this.text,
    required this.isCorrect,
    required this.isWrong,
  });

  final String text;
  final bool isCorrect;
  final bool isWrong;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    final Color background;
    final Color border;
    final Color iconColor;
    final IconData icon;

    if (isCorrect) {
      background = _correctBackground;
      border = _correct;
      iconColor = _correct;
      icon = Icons.check_circle;
    } else if (isWrong) {
      background = _wrongBackground;
      border = AppColors.error;
      iconColor = AppColors.error;
      icon = Icons.cancel;
    } else {
      background = AppColors.lightBlue;
      border = AppColors.lightBlue;
      iconColor = AppColors.grey;
      icon = Icons.circle_outlined;
    }

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(8.r),
        border: Border.all(color: border),
      ),
      child: Row(
        children: [
          Icon(icon, size: 18.sp, color: iconColor),
          Gap(8.w),
          Expanded(child: Text(text, style: textTheme.bodyMedium)),
        ],
      ),
    );
  }
}
