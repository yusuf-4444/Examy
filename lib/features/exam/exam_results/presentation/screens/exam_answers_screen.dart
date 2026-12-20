import 'dart:convert';

import 'package:examy_app/config/di/di.dart';
import 'package:examy_app/features/exam/exam_results/data/models/exam_result_hive_model.dart';
import 'package:examy_app/features/exam/exam_results/presentation/widgets/answers_list_widget.dart';
import 'package:hive_ce/hive_ce.dart';
import 'package:material_ui/material_ui.dart';

class ExamAnswersScreen extends StatelessWidget {
  const ExamAnswersScreen({super.key, this.resultKey});

  final int? resultKey;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final box = getIt<Box<ExamResultHiveModel>>();
    final result = resultKey == null
        ? (box.isEmpty ? null : box.values.last)
        : box.get(resultKey);

    final rows = result == null
        ? <Map<String, dynamic>>[]
        : (jsonDecode(result.questionJson) as List<dynamic>)
              .map((row) => row as Map<String, dynamic>)
              .toList();

    return Scaffold(
      appBar: AppBar(title: Text('Answers', style: textTheme.titleLarge)),
      body: rows.isEmpty
          ? const Center(child: Text('No answers yet'))
          : AnswersListWidget(rows: rows),
    );
  }
}
