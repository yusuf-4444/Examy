import 'package:examy_app/core/constants/ui_strings.dart';
import 'package:examy_app/core/theme/app_colors.dart';
import 'package:examy_app/core/widgets/section_label.dart';
import 'package:examy_app/core/widgets/state_view.dart';
import 'package:examy_app/core/widgets/wordmark.dart';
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
    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: EdgeInsets.fromLTRB(20.w, 12.h, 20.w, 0),
              child: const Wordmark(size: 26),
            ),
            Gap(22.h),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: HomeSearchFieldWidget(
                onChanged: (value) =>
                    context.read<SubjectsViewModel>().search(value),
              ),
            ),
            Gap(24.h),
            Expanded(
              child: BlocBuilder<SubjectsViewModel, SubjectsState>(
                builder: (context, state) {
                  final subjectsState = state.subjectsState;
                  final subjects = _filter(state);

                  if (subjectsState.isLoading) {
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

                  if (subjectsState.errorMessage != null) {
                    return StateView(
                      title: subjectsState.errorMessage!,
                      actionLabel: AppStrings.retry,
                      onAction: () =>
                          context.read<SubjectsViewModel>().getSubjects(),
                    );
                  }

                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 20.w),
                        child: SectionLabel(
                          AppStrings.browseBySubject,
                          trailing: subjects.isEmpty
                              ? null
                              : subjects.length.toString().padLeft(2, '0'),
                        ),
                      ),
                      Expanded(
                        child: subjects.isEmpty
                            ? StateView(
                                title: state.subjects.isEmpty
                                    ? AppStrings.noSubjects
                                    : AppStrings.noSearchResult,
                              )
                            : ListView.separated(
                                padding: EdgeInsets.fromLTRB(
                                  20.w,
                                  4.h,
                                  20.w,
                                  24.h,
                                ),
                                itemCount: subjects.length,
                                separatorBuilder: (context, index) => Divider(
                                  height: 1,
                                  color: AppColors.ruleSoft,
                                ),
                                itemBuilder: (context, index) {
                                  final subject = subjects[index];
                                  return SubjectCardWidget(
                                    index: index + 1,
                                    subject: subject,
                                    onTap: () => context.pushNamed(
                                      'exams',
                                      extra: subject,
                                    ),
                                  );
                                },
                              ),
                      ),
                    ],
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
