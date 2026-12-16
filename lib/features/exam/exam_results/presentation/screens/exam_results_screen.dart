import 'package:examy_app/config/di/di.dart';
import 'package:examy_app/features/exam/exam_results/data/models/exam_result_hive_model.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:hive_ce/hive_ce.dart';
import 'package:material_ui/material_ui.dart';

class ExamResultsScreen extends StatelessWidget {
  const ExamResultsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final box = getIt<Box<ExamResultHiveModel>>();
    final result = box.isEmpty ? null : box.values.last;

    return Scaffold(
      appBar: AppBar(title: Text('Results', style: textTheme.titleLarge)),
      body: result == null
          ? const Center(child: Text('No results yet'))
          : Padding(
              padding: EdgeInsets.all(24.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Gap(24.h),
                  if (result.examTitle.isNotEmpty) ...[
                    Text(
                      result.examTitle,
                      textAlign: TextAlign.center,
                      style: textTheme.titleLarge,
                    ),
                    Gap(4.h),
                  ],
                  if (result.subjectName.isNotEmpty)
                    Text(
                      result.subjectName,
                      textAlign: TextAlign.center,
                      style: textTheme.bodyMedium,
                    ),
                  Gap(24.h),
                  Text(
                    '${result.percentage.toStringAsFixed(0)}%',
                    textAlign: TextAlign.center,
                    style: textTheme.displayLarge,
                  ),
                  Gap(32.h),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Correct', style: textTheme.titleMedium),
                      Text('${result.correct}', style: textTheme.titleMedium),
                    ],
                  ),
                  Gap(12.h),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Incorrect', style: textTheme.titleMedium),
                      Text('${result.wrong}', style: textTheme.titleMedium),
                    ],
                  ),
                  Gap(12.h),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Duration', style: textTheme.titleMedium),
                      Text(
                        '${result.durationMinutes} min',
                        style: textTheme.titleMedium,
                      ),
                    ],
                  ),
                ],
              ),
            ),
    );
  }
}
