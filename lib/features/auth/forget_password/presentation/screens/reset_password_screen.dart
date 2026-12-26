import 'package:examy_app/core/constants/ui_strings.dart';
import 'package:examy_app/core/theme/app_colors.dart';
import 'package:examy_app/core/validators/app_validators.dart';
import 'package:examy_app/features/auth/forget_password/presentation/cubit/reset_password_cubit/reset_password_event.dart';
import 'package:examy_app/features/auth/forget_password/presentation/cubit/reset_password_cubit/reset_password_state.dart';
import 'package:examy_app/features/auth/forget_password/presentation/cubit/reset_password_cubit/reset_password_view_model.dart';
import 'package:examy_app/features/auth/forget_password/presentation/widgets/auth_header.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:material_ui/material_ui.dart';

class ResetPasswordScreen extends StatefulWidget {
  const ResetPasswordScreen({super.key, required this.email});
  final String? email;

  @override
  State<ResetPasswordScreen> createState() => _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends State<ResetPasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  final _passwordController = TextEditingController();
  final _confirmController = TextEditingController();

  bool _isPasswordVisible = false;

  @override
  void dispose() {
    _passwordController.dispose();
    _confirmController.dispose();
    super.dispose();
  }

  void _onContinue() {
    if (!_formKey.currentState!.validate()) return;
    context.read<ResetPasswordViewModel>().doEvent(
      ResetPassword(
        email: widget.email!,
        newPassword: _passwordController.text.trim(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: SafeArea(
        top: false,
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 24.w),
          child: Form(
            key: _formKey,
            autovalidateMode: AutovalidateMode.disabled,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const AuthHeader(
                  title: AppStrings.resetPassword,
                  note: AuthNote(text: AppStrings.passwordRules),
                ),
                TextFormField(
                  controller: _passwordController,
                  obscureText: !_isPasswordVisible,
                  validator: Validators.password,
                  decoration: InputDecoration(
                    suffixIcon: IconButton(
                      iconSize: 20.sp,
                      color: AppColors.inkSoft,
                      icon: Icon(
                        _isPasswordVisible
                            ? Icons.visibility_outlined
                            : Icons.visibility_off_outlined,
                      ),
                      onPressed: () {
                        setState(() {
                          _isPasswordVisible = !_isPasswordVisible;
                        });
                      },
                    ),
                    labelText: AppStrings.newPassword,
                    hintText: AppStrings.enterYourPassword,
                  ),
                ),
                Gap(18.h),
                TextFormField(
                  controller: _confirmController,
                  obscureText: !_isPasswordVisible,
                  validator: (v) => v == _passwordController.text
                      ? null
                      : AppStrings.passwordsDontMatch,
                  decoration: InputDecoration(
                    suffixIcon: IconButton(
                      iconSize: 20.sp,
                      color: AppColors.inkSoft,
                      icon: Icon(
                        _isPasswordVisible
                            ? Icons.visibility_outlined
                            : Icons.visibility_off_outlined,
                      ),
                      onPressed: () {
                        setState(() {
                          _isPasswordVisible = !_isPasswordVisible;
                        });
                      },
                    ),
                    labelText: AppStrings.confirmPassword,
                    hintText: AppStrings.confirmPassword,
                  ),
                ),
                Gap(32.h),
                BlocConsumer<ResetPasswordViewModel, ResetPasswordState>(
                  listenWhen: (previous, current) =>
                      previous.resetPasswordState != current.resetPasswordState,
                  listener: (context, state) {
                    final s = state.resetPasswordState;
                    if (s.data == true) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text(AppStrings.passwordResetSuccess),
                        ),
                      );
                      // TODO: Navigate to login screen
                    }
                  },
                  builder: (context, state) {
                    final isLoading = state.resetPasswordState.isLoading;
                    return ElevatedButton(
                      onPressed: _onContinue,
                      child: isLoading
                          ? SizedBox(
                              height: 18.h,
                              width: 18.h,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                color: AppColors.paper,
                              ),
                            )
                          : const Text(AppStrings.continuee),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
