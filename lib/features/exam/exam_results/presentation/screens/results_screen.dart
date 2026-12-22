import 'package:examy_app/core/constants/ui_strings.dart';
import 'package:examy_app/features/exam/exam_results/presentation/cubit/results_state.dart';
import 'package:examy_app/features/exam/exam_results/presentation/cubit/results_view_model.dart';
import 'package:examy_app/features/exam/exam_results/presentation/widgets/result_card_widget.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class ResultsScreen extends StatelessWidget {
  const ResultsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(
        title: Text(AppStrings.results, style: textTheme.titleLarge),
      ),
      body: BlocBuilder<ResultsViewModel, ResultsState>(
        builder: (context, state) {
          return switch (state) {
            Initial() ||
            Loading() => const Center(child: CircularProgressIndicator()),
            Empty() => const Center(child: Text('No results found')),
            ResultsError(:final message) => Center(child: Text(message)),
            Success(:final results) => ListView.builder(
              padding: EdgeInsets.all(16.w),
              itemCount: results.length,
              itemBuilder: (context, index) {
                final entry = results[index];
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
          };
        },
      ),
    );
  }
}
