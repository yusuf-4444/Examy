import 'package:examy_app/config/router/app_routes.dart';
import 'package:examy_app/core/constants/ui_strings.dart';
import 'package:examy_app/core/theme/app_colors.dart';
import 'package:examy_app/core/theme/app_typography.dart';
import 'package:examy_app/core/validators/app_validators.dart';
import 'package:examy_app/features/auth/forget_password/presentation/widgets/auth_header.dart';
import 'package:examy_app/features/auth/sign_in/presentation/cubit/sign_in_cubit/sign_in_event.dart';
import 'package:examy_app/features/auth/sign_in/presentation/cubit/sign_in_cubit/sign_in_state.dart';
import 'package:examy_app/features/auth/sign_in/presentation/cubit/sign_in_cubit/sign_in_view_model.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class SignInScreen extends StatefulWidget {
  const SignInScreen({super.key});

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  bool _isPasswordVisible = false;
  bool _rememberMe = false;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _onLogin() {
    if (!_formKey.currentState!.validate()) return;

    context.read<SignInViewModel>().doEvent(
      SignIn(
        email: _emailController.text.trim(),
        password: _passwordController.text,
        rememberMe: _rememberMe,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 24.w),
          child: Form(
            key: _formKey,
            autovalidateMode: AutovalidateMode.disabled,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const AuthHeader(
                  title: AppStrings.login,
                  subtitle: AppStrings.loginSubtitle,
                ),
                TextFormField(
                  controller: _emailController,
                  keyboardType: TextInputType.emailAddress,
                  textInputAction: TextInputAction.next,
                  validator: Validators.email,
                  decoration: const InputDecoration(
                    labelText: AppStrings.email,
                    hintText: AppStrings.enterYourEmail,
                  ),
                ),
                Gap(18.h),
                TextFormField(
                  controller: _passwordController,
                  obscureText: !_isPasswordVisible,
                  validator: AppValidators.validateRequired,
                  decoration: InputDecoration(
                    labelText: AppStrings.password,
                    hintText: AppStrings.enterYourPassword,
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
                  ),
                ),
                Gap(10.h),
                Row(
                  children: [
                    Checkbox(
                      value: _rememberMe,
                      onChanged: (value) {
                        setState(() {
                          _rememberMe = value ?? false;
                        });
                      },
                    ),
                    Gap(8.w),
                    Text(
                      AppStrings.rememberMe,
                      style: AppText.small.copyWith(fontSize: 13.sp),
                    ),
                    const Spacer(),
                    TextButton(
                      onPressed: () => context.pushNamed('forgetPassword'),
                      child: Text(
                        AppStrings.forgetPassword,
                        style: AppText.small.copyWith(
                          fontSize: 13.sp,
                          fontWeight: FontWeight.w600,
                          color: AppColors.ink,
                          decoration: TextDecoration.underline,
                          decorationColor: AppColors.inkFaint,
                        ),
                      ),
                    ),
                  ],
                ),
                Gap(28.h),
                BlocConsumer<SignInViewModel, SignInState>(
                  listenWhen: (previous, current) =>
                      previous.signInState != current.signInState,
                  listener: (context, state) {
                    final s = state.signInState;
                    if (s.data != null) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text(AppStrings.loginSuccess)),
                      );
                      context.go("home");
                    } else if (s.errorMessage != null) {
                      ScaffoldMessenger.of(
                        context,
                      ).showSnackBar(SnackBar(content: Text(s.errorMessage!)));
                    }
                  },
                  builder: (context, state) {
                    final isLoading = state.signInState.isLoading;
                    return ElevatedButton(
                      onPressed: isLoading ? null : _onLogin,
                      child: isLoading
                          ? SizedBox(
                              height: 18.h,
                              width: 18.h,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                color: AppColors.paper,
                              ),
                            )
                          : const Text(AppStrings.login),
                    );
                  },
                ),
                Gap(26.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      AppStrings.dontHaveAccount,
                      style: AppText.small.copyWith(fontSize: 13.sp),
                    ),
                    Gap(6.w),
                    TextButton(
                      onPressed: () => context.push(AppRoutes.signUp),
                      child: Text(
                        AppStrings.signUp,
                        style: AppText.small.copyWith(
                          fontSize: 13.sp,
                          fontWeight: FontWeight.w600,
                          color: AppColors.ink,
                          decoration: TextDecoration.underline,
                          decorationColor: AppColors.inkFaint,
                        ),
                      ),
                    ),
                  ],
                ),
                Gap(24.h),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
