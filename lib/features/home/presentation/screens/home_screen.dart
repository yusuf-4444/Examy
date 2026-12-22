import 'package:examy_app/core/constants/ui_strings.dart';
import 'package:examy_app/core/theme/app_colors.dart';
import 'package:examy_app/features/home/domain/entities/subject_entity.dart';
import 'package:examy_app/features/home/presentation/subjects_cubit/subjects_state.dart';
import 'package:examy_app/features/home/presentation/subjects_cubit/subjects_view_model.dart';
import 'package:examy_app/features/home/presentation/widgets/home_bottom_bar_widget.dart';
import 'package:examy_app/features/home/presentation/widgets/home_search_field_widget.dart';
import 'package:examy_app/features/home/presentation/widgets/subject_card_widget.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  List<SubjectEntity> _filter(SubjectsState state) {
    final query = state.query.trim().toLowerCase();
    if (query.isEmpty) {
      return state.subjects;
    }
    return state.subjects
        .where((subject) => subject.name.toLowerCase().contains(query))
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(
        title: Text(
          AppStrings.homeTitle,
          style: textTheme.titleLarge!.copyWith(color: AppColors.blue),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Gap(8.h),
            HomeSearchFieldWidget(
              onChanged: (value) =>
                  context.read<SubjectsViewModel>().search(value),
            ),
            Gap(24.h),
            Text(AppStrings.browseBySubject, style: textTheme.titleLarge),
            Gap(16.h),
            Expanded(
              child: BlocBuilder<SubjectsViewModel, SubjectsState>(
                builder: (context, state) {
                  final subjectsState = state.subjectsState;
                  if (subjectsState.isLoading) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  if (subjectsState.errorMessage != null) {
                    return Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          subjectsState.errorMessage!,
                          style: textTheme.bodyMedium,
                          textAlign: TextAlign.center,
                        ),
                        Gap(12.h),
                        TextButton(
                          onPressed: () =>
                              context.read<SubjectsViewModel>().getSubjects(),
                          child: const Text(AppStrings.retry),
                        ),
                      ],
                    );
                  }
                  final subjects = _filter(state);
                  if (subjects.isEmpty) {
                    return Center(
                      child: Text(
                        state.subjects.isEmpty
                            ? AppStrings.noSubjects
                            : AppStrings.noSearchResult,
                        style: textTheme.bodyMedium,
                        textAlign: TextAlign.center,
                      ),
                    );
                  }
                  return ListView.separated(
                    padding: EdgeInsets.only(bottom: 16.h),
                    itemCount: subjects.length,
                    separatorBuilder: (context, index) => Gap(12.h),
                    itemBuilder: (context, index) {
                      final subject = subjects[index];
                      return SubjectCardWidget(
                        subject: subject,
                        onTap: () => context.pushNamed('exams', extra: subject),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: HomeBottomBarWidget(),
    );
  }
}
