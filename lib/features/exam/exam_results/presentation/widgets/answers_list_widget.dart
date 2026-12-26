import 'package:examy_app/features/exam/exam_results/data/models/question_result_hive_model.dart';
import 'package:examy_app/features/exam/exam_results/presentation/widgets/answer_question_card_widget.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

class AnswersListWidget extends StatelessWidget {
  const AnswersListWidget({super.key, required this.rows});

  final List<QuestionResultHiveModel> rows;

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: EdgeInsets.fromLTRB(20.w, 8.h, 20.w, 24.h),
      itemCount: rows.length,
      itemBuilder: (context, index) => Padding(
        padding: EdgeInsets.only(bottom: 12.h),
        child: AnswerQuestionCardWidget(row: rows[index], index: index + 1),
      ),
    );
  }
}
