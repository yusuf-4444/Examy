import 'package:examy_app/core/constants/ui_strings.dart';
import 'package:examy_app/core/theme/app_colors.dart';
import 'package:examy_app/core/theme/app_typography.dart';
import 'package:examy_app/core/widgets/state_view.dart';
import 'package:examy_app/features/exam/exam_results/presentation/cubit/results_state.dart';
import 'package:examy_app/features/exam/exam_results/presentation/cubit/results_view_model.dart';
import 'package:examy_app/features/exam/exam_results/presentation/widgets/result_card_widget.dart';
import 'package:examy_app/features/home/presentation/widgets/home_bottom_bar_widget.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class ResultsScreen extends StatelessWidget {
  const ResultsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          AppStrings.results,
          style: AppText.title.copyWith(fontSize: 19.sp),
        ),
      ),
      bottomNavigationBar: const HomeBottomBarWidget(currentIndex: 1),
      body: BlocBuilder<ResultsViewModel, ResultsState>(
        builder: (context, state) {
          return switch (state) {
            Initial() || Loading() => Center(
              child: SizedBox(
                width: 22.w,
                height: 22.w,
                child: const CircularProgressIndicator(
                  strokeWidth: 2,
                  color: AppColors.ink,
                ),
              ),
            ),
            Empty() => const StateView(title: 'No results found'),
            ResultsError(:final message) => StateView(title: message),
            Success(:final results) => ListView.separated(
              padding: EdgeInsets.fromLTRB(20.w, 8.h, 20.w, 24.h),
              itemCount: results.length,
              separatorBuilder: (context, index) => SizedBox(height: 10.h),
              itemBuilder: (context, index) {
                final entry = results[index];
                return ResultCardWidget(
                  result: entry.value,
                  onTap: () =>
                      context.pushNamed('examAnswers', extra: entry.key),
                );
              },
            ),
          };
        },
      ),
    );
  }
}
