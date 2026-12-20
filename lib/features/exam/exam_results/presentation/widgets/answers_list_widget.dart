import 'package:examy_app/features/exam/exam_results/presentation/widgets/answer_question_card_widget.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

class AnswersListWidget extends StatelessWidget {
  const AnswersListWidget({super.key, required this.rows});

  final List<Map<String, dynamic>> rows;

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
      itemCount: rows.length,
      itemBuilder: (context, index) => Padding(
        padding: EdgeInsets.only(bottom: 12.h),
        child: AnswerQuestionCardWidget(row: rows[index]),
      ),
    );
  }
}
