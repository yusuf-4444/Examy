import 'package:examy_app/config/di/di.dart';
import 'package:examy_app/core/constants/ui_strings.dart';
import 'package:examy_app/core/theme/app_typography.dart';
import 'package:examy_app/core/widgets/state_view.dart';
import 'package:examy_app/features/exam/exam_results/data/models/exam_result_hive_model.dart';
import 'package:examy_app/features/exam/exam_results/data/models/question_result_hive_model.dart';
import 'package:examy_app/features/exam/exam_results/presentation/widgets/answers_list_widget.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hive_ce/hive_ce.dart';
import 'package:material_ui/material_ui.dart';

class ExamAnswersScreen extends StatelessWidget {
  const ExamAnswersScreen({super.key, this.resultKey});

  final int? resultKey;

  @override
  Widget build(BuildContext context) {
    final box = getIt<Box<ExamResultHiveModel>>();
    final result = resultKey == null
        ? (box.isEmpty ? null : box.values.last)
        : box.get(resultKey);

    final List<QuestionResultHiveModel> rows = result?.questionResults ?? [];

    return Scaffold(
      appBar: AppBar(
        title: Text(
          AppStrings.answers,
          style: AppText.title.copyWith(fontSize: 19.sp),
        ),
      ),
      body: rows.isEmpty
          ? const StateView(title: AppStrings.noResultsYet)
          : AnswersListWidget(rows: rows),
    );
  }
}
