import 'package:examy_app/config/router/app_routes.dart';
import 'package:examy_app/core/constants/ui_strings.dart';
import 'package:examy_app/core/theme/app_colors.dart';
import 'package:examy_app/core/theme/app_typography.dart';
import 'package:examy_app/core/validators/app_validators.dart';
import 'package:examy_app/features/auth/forget_password/presentation/widgets/auth_header.dart';
import 'package:examy_app/features/auth/sign_up/domain/entities/sign_up_entity_request.dart';
import 'package:examy_app/features/auth/sign_up/presentation/cubit/sign_up_cubit/sign_up_event.dart';
import 'package:examy_app/features/auth/sign_up/presentation/cubit/sign_up_cubit/sign_up_state.dart';
import 'package:examy_app/features/auth/sign_up/presentation/cubit/sign_up_cubit/sign_up_view_model.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final _formKey = GlobalKey<FormState>();
  final _usernameController = TextEditingController();
  final _firstNameController = TextEditingController();
  final _lastNameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  bool _isPasswordVisible = false;

  @override
  void dispose() {
    _usernameController.dispose();
    _firstNameController.dispose();
    _lastNameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  void _onSignUp() {
    if (!_formKey.currentState!.validate()) return;

    context.read<SignUpViewModel>().doEvent(
      SignUp(
        signUpRequest: SignUpEntityRequest(
          username: _usernameController.text.trim(),
          firstName: _firstNameController.text.trim(),
          lastName: _lastNameController.text.trim(),
          email: _emailController.text.trim(),
          password: _passwordController.text,
          rePassword: _confirmPasswordController.text,
          phoneNumber: _phoneController.text.trim(),
        ),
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
                  title: AppStrings.signUp,
                  subtitle: AppStrings.signUpSubtitle,
                ),
                TextFormField(
                  controller: _usernameController,
                  textInputAction: TextInputAction.next,
                  validator: AppValidators.validateRequired,
                  decoration: const InputDecoration(
                    labelText: AppStrings.username,
                    hintText: AppStrings.enterYourUsername,
                  ),
                ),
                Gap(16.h),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: TextFormField(
                        controller: _firstNameController,
                        textInputAction: TextInputAction.next,
                        validator: AppValidators.validateRequired,
                        decoration: const InputDecoration(
                          labelText: AppStrings.firstName,
                          hintText: AppStrings.enterYourFirstName,
                        ),
                      ),
                    ),
                    Gap(18.w),
                    Expanded(
                      child: TextFormField(
                        controller: _lastNameController,
                        textInputAction: TextInputAction.next,
                        validator: AppValidators.validateRequired,
                        decoration: const InputDecoration(
                          labelText: AppStrings.lastName,
                          hintText: AppStrings.enterYourLastName,
                        ),
                      ),
                    ),
                  ],
                ),
                Gap(16.h),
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
                Gap(16.h),
                TextFormField(
                  controller: _phoneController,
                  keyboardType: TextInputType.phone,
                  textInputAction: TextInputAction.next,
                  validator: AppValidators.validatePhoneNumber,
                  decoration: const InputDecoration(
                    labelText: AppStrings.phoneNumber,
                    hintText: AppStrings.enterYourPhoneNumber,
                  ),
                ),
                Gap(16.h),
                TextFormField(
                  controller: _passwordController,
                  obscureText: !_isPasswordVisible,
                  validator: Validators.password,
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
                Gap(16.h),
                TextFormField(
                  controller: _confirmPasswordController,
                  obscureText: !_isPasswordVisible,
                  validator: (value) => AppValidators.validateConfirmPassword(
                    value,
                    _passwordController.text,
                  ),
                  decoration: const InputDecoration(
                    labelText: AppStrings.confirmPassword,
                    hintText: AppStrings.confirmPassword,
                  ),
                ),
                Gap(28.h),
                BlocConsumer<SignUpViewModel, SignUpState>(
                  listenWhen: (previous, current) =>
                      previous.signUpState != current.signUpState,
                  listener: (context, state) {
                    final s = state.signUpState;
                    if (s.data != null) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text(AppStrings.signUpSuccess)),
                      );
                      context.go(AppRoutes.signIn);
                    } else if (s.errorMessage != null) {
                      ScaffoldMessenger.of(
                        context,
                      ).showSnackBar(SnackBar(content: Text(s.errorMessage!)));
                    }
                  },
                  builder: (context, state) {
                    final isLoading = state.signUpState.isLoading;
                    return ElevatedButton(
                      onPressed: isLoading ? null : _onSignUp,
                      child: isLoading
                          ? SizedBox(
                              height: 18.h,
                              width: 18.h,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                color: AppColors.paper,
                              ),
                            )
                          : const Text(AppStrings.signUp),
                    );
                  },
                ),
                Gap(20.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      AppStrings.alreadyHaveAccount,
                      style: AppText.small.copyWith(fontSize: 13.sp),
                    ),
                    Gap(6.w),
                    TextButton(
                      onPressed: () => context.go(AppRoutes.signIn),
                      child: Text(
                        AppStrings.signIn,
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
