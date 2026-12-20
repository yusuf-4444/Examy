import 'package:examy_app/config/di/di.dart';
import 'package:examy_app/core/constants/ui_strings.dart';
import 'package:examy_app/features/exam/exam_results/data/models/exam_result_hive_model.dart';
import 'package:examy_app/features/exam/exam_results/presentation/widgets/result_card_widget.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:hive_ce_flutter/hive_flutter.dart';
import 'package:material_ui/material_ui.dart';

class ResultsScreen extends StatelessWidget {
  const ResultsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final box = getIt<Box<ExamResultHiveModel>>();
    final entries = box.toMap().entries.toList().reversed.toList();
    return Scaffold(
      appBar: AppBar(title: Text('Results', style: textTheme.titleLarge)),
      body: entries.isEmpty
          ? Center(child: Text(AppStrings.noResultsYet))
          : ListView.builder(
              padding: EdgeInsets.all(16.w),
              itemCount: entries.length,
              itemBuilder: (context, index) {
                final entry = entries[index];
                return Padding(
                  padding: EdgeInsets.only(bottom: 12.h),
                  child: ResultCardWidget(
                    result: entry.value,
                    onTap: () =>
                        context.pushNamed('examAnswers', extra: entry.key),
                  ),
                );
              },
            ),
    );
  }
}
