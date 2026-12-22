import 'package:examy_app/core/constants/ui_strings.dart';
import 'package:examy_app/features/home/domain/entities/subject_entity.dart';
import 'package:examy_app/features/home/presentation/exams_cubit/exams_intent.dart';
import 'package:examy_app/features/home/presentation/exams_cubit/exams_state.dart';
import 'package:examy_app/features/home/presentation/exams_cubit/exams_view_model.dart';

import 'package:examy_app/features/home/presentation/widgets/exam_group_widget.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class ExamsScreen extends StatelessWidget {
  const ExamsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final subject = GoRouterState.of(context).extra as SubjectEntity?;

    if (subject == null) {
      return Scaffold(
        appBar: AppBar(
          title: Text(AppStrings.examsTitle, style: textTheme.titleLarge),
        ),
        body: Center(
          child: Text(AppStrings.missingSubject, style: textTheme.bodyMedium),
        ),
      );
    }

    final currentSubject = subject;

    return Scaffold(
      appBar: AppBar(
        title: Text(currentSubject.name, style: textTheme.titleLarge),
      ),
      body: BlocBuilder<ExamsViewModel, ExamsState>(
        builder: (context, state) {
          final examsState = state.examsState;

          if (examsState.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (examsState.errorMessage != null) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    examsState.errorMessage!,
                    style: textTheme.bodyMedium,
                    textAlign: TextAlign.center,
                  ),
                  Gap(12.h),
                  TextButton(
                    onPressed: () => context
                        .read<ExamsViewModel>()
                        .handleIntent(const RetryExams()),
                    child: const Text(AppStrings.retry),
                  ),
                ],
              ),
            );
          }

          if (state.exams.isEmpty) {
            return Center(
              child: Text(AppStrings.noExams, style: textTheme.bodyMedium),
            );
          }

          final subjectName = state.subjectName.isEmpty
              ? currentSubject.name
              : state.subjectName;

          return SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
            child: ExamGroupWidget(
              subjectName: subjectName,
              subjectIcon: currentSubject.icon,
              exams: state.exams,
              onExamTap: (exam) => context.pushNamed(
                'examStart',
                extra: (
                  exam: exam,
                  subjectName: subjectName,
                  subjectIcon: currentSubject.icon,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
