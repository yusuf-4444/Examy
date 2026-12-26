import 'package:examy_app/config/router/app_routes.dart';
import 'package:examy_app/core/constants/ui_strings.dart';
import 'package:examy_app/core/theme/app_colors.dart';
import 'package:examy_app/core/theme/app_typography.dart';
import 'package:examy_app/core/widgets/section_label.dart';
import 'package:examy_app/features/auth/logout/presentation/cubit/logout_cubit/logout_state.dart';
import 'package:examy_app/features/auth/logout/presentation/cubit/logout_cubit/logout_view_model.dart';
import 'package:examy_app/features/profile_tap/presentation/views/widgets/logout_confirm_dialog.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

/// The foot of the profile page: one line that ends the session, drawn like a
/// row of the form above it instead of a second filled button. The page keeps
/// a single primary action (Update) and the exit still reads as part of the
/// printed sheet.
class LogoutSection extends StatelessWidget {
  const LogoutSection({super.key, required this.email});

  final String email;

  Future<void> _confirmLogout(BuildContext context) async {
    final viewModel = context.read<LogoutViewModel>();

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => const LogoutConfirmDialog(),
    );

    if (confirmed != true) return;
    await viewModel.logout();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<LogoutViewModel, LogoutState>(
      listenWhen: (previous, current) =>
          previous.errorMessage != current.errorMessage ||
          previous.isLoggedOut != current.isLoggedOut,
      listener: (context, state) {
        if (state.errorMessage != null) {
          ScaffoldMessenger.of(context)
            ..hideCurrentSnackBar()
            ..showSnackBar(SnackBar(content: Text(state.errorMessage!)));
        }
        if (state.isLoggedOut) {
          ScaffoldMessenger.of(context).hideCurrentSnackBar();
          context.go(AppRoutes.signIn);
        }
      },
      builder: (context, state) {
        final isLoading = state.isLoading;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Gap(36.h),
            const SectionLabel(AppStrings.session),
            InkWell(
              onTap: isLoading ? null : () => _confirmLogout(context),
              child: Container(
                padding: EdgeInsets.symmetric(vertical: 14.h),
                decoration: const BoxDecoration(
                  border: Border(
                    bottom: BorderSide(color: AppColors.ruleSoft),
                  ),
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.logout,
                      size: 18.sp,
                      color: isLoading ? AppColors.inkFaint : AppColors.inkSoft,
                    ),
                    Gap(12.w),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            AppStrings.logOut,
                            style: AppText.body.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          if (email.isNotEmpty) ...[
                            Gap(2.h),
                            Text(
                              '${AppStrings.signedInAs} $email',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: AppText.small.copyWith(
                                fontSize: 12.5.sp,
                                color: AppColors.inkFaint,
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                    Gap(12.w),
                    if (isLoading)
                      SizedBox(
                        width: 16.w,
                        height: 16.w,
                        child: const CircularProgressIndicator(
                          strokeWidth: 2,
                          color: AppColors.ink,
                        ),
                      )
                    else
                      Icon(
                        Icons.arrow_forward,
                        size: 16.sp,
                        color: AppColors.inkFaint,
                      ),
                  ],
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
