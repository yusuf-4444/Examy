import 'package:examy_app/features/profile_tap/presentation/view_models/profile_cubit/profile_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../../core/constants/ui_strings.dart';
import '../../../../../core/validators/app_validators.dart';
import '../../../data/models/chnage_pssword_dto/change_password_dto.dart';
import '../../view_models/profile_cubit/profile_cubit.dart';
import '../../view_models/profile_cubit/profile_events.dart';

class ChangePasswordViewBody extends StatefulWidget {
  const ChangePasswordViewBody({super.key});

  @override
  State<ChangePasswordViewBody> createState() => _ChangePasswordViewBodyState();
}

class _ChangePasswordViewBodyState extends State<ChangePasswordViewBody> {
  late final TextEditingController _currentPasswordController;
  late final TextEditingController _newPasswordController;
  late final TextEditingController _confirmPasswordController;
  final _formKey = GlobalKey<FormState>();
  bool _isButtonEnabled = true;
  bool _hasPressedButton = false;

  @override
  void initState() {
    super.initState();
    _currentPasswordController = TextEditingController();
    _newPasswordController = TextEditingController();
    _confirmPasswordController = TextEditingController();
  }

  @override
  void dispose() {
    _currentPasswordController.dispose();
    _newPasswordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  void _validateChangePasswordForm() {
    final isFormValid = _formKey.currentState?.validate() ?? false;
    if (isFormValid != _isButtonEnabled) {
      setState(() => _isButtonEnabled = isFormValid);
    }
  }

  void _submitUpdate() {
    final isFormValid = _formKey.currentState?.validate() ?? false;
    setState(() => _hasPressedButton = true);

    if (!isFormValid) {
      setState(() => _isButtonEnabled = false);
      return;
    }

    context.read<ProfileCubit>().doIntent(
      ChangeUserPassword(
        changeUserPassword: ChangePasswordDto(
          oldPassword: _currentPasswordController.text,
          newPassword: _newPasswordController.text,
          confirmPassword: _confirmPasswordController.text,
        ),
      ),
    );
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: BlocConsumer<ProfileCubit, ProfileState>(
        listenWhen: (previous, current) =>
            previous.changePasswordState != current.changePasswordState,
        listener: (context, state) {
          final passwordState = state.changePasswordState;
          if (passwordState.errorMessage != null) {
            _showMessage(passwordState.errorMessage!);
          }
          if (passwordState.data != null) {
            _showMessage(AppStrings.passwordChangeSuccessMessage);
            context.pop();
          }
        },
        builder: (context, state) {
          final isLoading = state.changePasswordState.isLoading;
          return Form(
            onChanged: _hasPressedButton ? _validateChangePasswordForm : null,
            key: _formKey,
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: Padding(
                padding: EdgeInsets.only(top: 16.h),
                child: Column(
                  spacing: 24.h,
                  children: [
                    TextFormField(
                      obscureText: true,
                      controller: _currentPasswordController,
                      validator: AppValidators.validateRequired,
                      decoration: const InputDecoration(
                        hintText: AppStrings.currentPasswordHint,
                        labelText: AppStrings.currentPasswordLabel,
                      ),
                    ),
                    TextFormField(
                      obscureText: true,
                      validator: Validators.password,
                      controller: _newPasswordController,
                      autovalidateMode: AutovalidateMode.onUserInteraction,
                      decoration: const InputDecoration(
                        hintText: AppStrings.newPasswordHint,
                        labelText: AppStrings.newPasswordLabel,
                      ),
                    ),
                    TextFormField(
                      obscureText: true,
                      validator: (value) =>
                          AppValidators.validateConfirmPassword(
                            value,
                            _newPasswordController.text,
                          ),
                      controller: _confirmPasswordController,
                      decoration: const InputDecoration(
                        hintText: AppStrings.confirmNewPasswordHint,
                        labelText: AppStrings.confirmNewPasswordLabel,
                      ),
                    ),
                    ElevatedButton(
                      onPressed: _isButtonEnabled && !isLoading
                          ? _submitUpdate
                          : null,
                      child: isLoading
                          ? SizedBox(
                              height: 20.h,
                              width: 20.h,
                              child: const CircularProgressIndicator(
                                strokeWidth: 2,
                              ),
                            )
                          : const Text(AppStrings.update),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
