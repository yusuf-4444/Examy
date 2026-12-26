import 'package:examy_app/core/constants/ui_strings.dart';
import 'package:examy_app/core/theme/app_colors.dart';
import 'package:examy_app/core/theme/app_typography.dart';
import 'package:examy_app/features/auth/forget_password/presentation/cubit/reset_code_cubit/reset_code_event.dart';
import 'package:examy_app/features/auth/forget_password/presentation/cubit/reset_code_cubit/reset_code_state.dart';
import 'package:examy_app/features/auth/forget_password/presentation/cubit/reset_code_cubit/reset_code_view_model.dart';
import 'package:examy_app/features/auth/forget_password/presentation/screens/reset_password_screen.dart';
import 'package:examy_app/features/auth/forget_password/presentation/widgets/auth_header.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:material_ui/material_ui.dart';
import 'package:pinput/pinput.dart';

class ResetCodeScreen extends StatefulWidget {
  const ResetCodeScreen({super.key, this.email});

  final String? email;

  @override
  State<ResetCodeScreen> createState() => _ResetCodeScreenState();
}

class _ResetCodeScreenState extends State<ResetCodeScreen> {
  final _pinController = TextEditingController();

  @override
  void dispose() {
    _pinController.dispose();
    super.dispose();
  }

  void _verify(String code) {
    context.read<ResetCodeViewModel>().doEvent(EmailVerification(code: code));
  }

  void _resend() {
    if (widget.email != null) {
      _pinController.clear();
      context.read<ResetCodeViewModel>()
        ..reset()
        ..doEvent(ResendCode(email: widget.email!));
    }
  }

  @override
  Widget build(BuildContext context) {
    final digit = AppText.mono.copyWith(
      fontSize: 22.sp,
      fontWeight: FontWeight.w500,
      color: AppColors.ink,
    );

    final defaultPinTheme = PinTheme(
      width: 62.w,
      height: 66.h,
      textStyle: digit,
      decoration: BoxDecoration(
        color: AppColors.paperRaised,
        borderRadius: BorderRadius.circular(6.r),
        border: Border.all(color: AppColors.rule),
      ),
    );

    final focusedPinTheme = defaultPinTheme.copyDecorationWith(
      border: Border.all(color: AppColors.ink, width: 1.6),
      borderRadius: BorderRadius.circular(6.r),
    );

    final errorPinTheme = defaultPinTheme.copyWith(
      textStyle: digit.copyWith(color: AppColors.wrong),
      decoration: BoxDecoration(
        color: AppColors.wrongTint,
        borderRadius: BorderRadius.circular(6.r),
        border: Border.all(color: AppColors.wrong),
      ),
    );

    return Scaffold(
      appBar: AppBar(),
      body: SafeArea(
        top: false,
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 24.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const AuthHeader(
                title: AppStrings.emailVerification,
                subtitle: AppStrings.pleaseEnterYourCode,
              ),
              BlocConsumer<ResetCodeViewModel, ResetCodeState>(
                listenWhen: (previous, current) =>
                    previous.verifyCodeState != current.verifyCodeState,
                listener: (context, state) {
                  final s = state.verifyCodeState;
                  if (s.data == true) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text(AppStrings.codeVerified)),
                    );
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            ResetPasswordScreen(email: widget.email),
                      ),
                    );
                  } else if (s.errorMessage != null) {
                    ScaffoldMessenger.of(context)
                        .showSnackBar(SnackBar(content: Text(s.errorMessage!)));
                  }
                },
                builder: (context, state) {
                  final isLoading = state.verifyCodeState.isLoading;
                  final isError = state.verifyCodeState.errorMessage != null;

                  return Pinput(
                    enabled: !isLoading,
                    length: 4,
                    controller: _pinController,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    defaultPinTheme: defaultPinTheme,
                    focusedPinTheme: focusedPinTheme,
                    submittedPinTheme: focusedPinTheme,
                    errorPinTheme: errorPinTheme,
                    forceErrorState: isError,
                    errorText: AppStrings.invalidCode,
                    errorBuilder: (errorText, pin) => Padding(
                      padding: EdgeInsets.only(top: 10.h),
                      child: Row(
                        children: [
                          Icon(
                            Icons.error_outline,
                            size: 14.sp,
                            color: AppColors.wrong,
                          ),
                          Gap(6.w),
                          Text(
                            errorText ?? '',
                            style: AppText.small.copyWith(
                              fontSize: 12.sp,
                              color: AppColors.wrong,
                            ),
                          ),
                        ],
                      ),
                    ),
                    onChanged: (_) {
                      if (isError) {
                        context.read<ResetCodeViewModel>().reset();
                      }
                    },
                    onCompleted: _verify,
                  );
                },
              ),
              Gap(28.h),
              Row(
                children: [
                  Text(
                    AppStrings.didntReceiveCode,
                    style: AppText.small.copyWith(fontSize: 13.sp),
                  ),
                  Gap(6.w),
                  BlocConsumer<ResetCodeViewModel, ResetCodeState>(
                    listenWhen: (previous, current) =>
                        previous.resendCodeState != current.resendCodeState,
                    listener: (context, state) {
                      final s = state.resendCodeState;
                      if (s.data == true) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text(AppStrings.codeSent)),
                        );
                      } else if (s.errorMessage != null) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text(s.errorMessage!)),
                        );
                      }
                    },
                    builder: (context, state) {
                      final isLoading = state.resendCodeState.isLoading;

                      return isLoading
                          ? SizedBox(
                              width: 16.h,
                              height: 16.h,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                color: AppColors.ink,
                              ),
                            )
                          : TextButton(
                              onPressed: _resend,
                              child: Text(
                                AppStrings.resend,
                                style: AppText.small.copyWith(
                                  fontSize: 13.sp,
                                  fontWeight: FontWeight.w600,
                                  color: AppColors.ink,
                                  decoration: TextDecoration.underline,
                                  decorationColor: AppColors.inkFaint,
                                ),
                              ),
                            );
                    },
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
