import 'package:examy_app/core/constants/ui_strings.dart';
import 'package:examy_app/core/theme/app_colors.dart';
import 'package:examy_app/core/theme/app_typography.dart';
import 'package:examy_app/core/widgets/state_view.dart';
import 'package:examy_app/features/home/domain/entities/subject_entity.dart';
import 'package:examy_app/features/home/presentation/exams_cubit/exams_intent.dart';
import 'package:examy_app/features/home/presentation/exams_cubit/exams_state.dart';
import 'package:examy_app/features/home/presentation/exams_cubit/exams_view_model.dart';
import 'package:examy_app/features/home/presentation/widgets/exam_group_widget.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class ExamsScreen extends StatelessWidget {
  const ExamsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final subject = GoRouterState.of(context).extra as SubjectEntity?;

    if (subject == null) {
      return Scaffold(
        appBar: AppBar(),
        body: const StateView(title: AppStrings.missingSubject),
      );
    }

    final currentSubject = subject;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          currentSubject.name,
          style: AppText.title.copyWith(fontSize: 19.sp),
        ),
      ),
      body: BlocBuilder<ExamsViewModel, ExamsState>(
        builder: (context, state) {
          final examsState = state.examsState;

          if (examsState.isLoading) {
            return Center(
              child: SizedBox(
                width: 22.w,
                height: 22.w,
                child: const CircularProgressIndicator(
                  strokeWidth: 2,
                  color: AppColors.ink,
                ),
              ),
            );
          }

          if (examsState.errorMessage != null) {
            return StateView(
              title: examsState.errorMessage!,
              actionLabel: AppStrings.retry,
              onAction: () => context.read<ExamsViewModel>().handleIntent(
                const RetryExams(),
              ),
            );
          }

          if (state.exams.isEmpty) {
            return const StateView(title: AppStrings.noExams);
          }

          final subjectName = state.subjectName.isEmpty
              ? currentSubject.name
              : state.subjectName;

          return SingleChildScrollView(
            padding: EdgeInsets.fromLTRB(20.w, 12.h, 20.w, 24.h),
            child: ExamGroupWidget(
              subjectName: subjectName,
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
