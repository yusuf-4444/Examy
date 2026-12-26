import 'package:examy_app/core/theme/app_colors.dart';
import 'package:examy_app/core/theme/app_typography.dart';
import 'package:examy_app/core/widgets/section_label.dart';
import 'package:examy_app/core/widgets/state_view.dart';
import 'package:examy_app/features/profile_tap/presentation/view_models/profile_cubit/profile_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../../config/router/app_routes.dart';
import '../../../../../core/constants/ui_strings.dart';
import '../../../../../core/validators/app_validators.dart';
import '../../../data/models/user_info_response/user.dart';
import '../../view_models/profile_cubit/profile_cubit.dart';
import '../../view_models/profile_cubit/profile_events.dart';
import 'logout_section.dart';

class ProfileViewBody extends StatefulWidget {
  const ProfileViewBody({super.key});

  @override
  State<ProfileViewBody> createState() => _ProfileViewBodyState();
}

class _ProfileViewBodyState extends State<ProfileViewBody> {
  late final GlobalKey<FormState> _formKey;
  late TextEditingController _nameController;
  late TextEditingController _firstNameController;
  late TextEditingController _lastNameController;
  late TextEditingController _emailController;
  late TextEditingController _phoneController;
  late UserProfileDto _initialUserProfile;
  bool _didInitializeProfile = false;
  bool _hasProfileChanges = false;

  @override
  void initState() {
    _formKey = GlobalKey<FormState>();
    _nameController = TextEditingController();
    _firstNameController = TextEditingController();
    _lastNameController = TextEditingController();
    _emailController = TextEditingController();
    _phoneController = TextEditingController();

    super.initState();
  }

  @override
  void dispose() {
    _nameController.dispose();
    _firstNameController.dispose();
    _lastNameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  void _submitUpdate() {
    if (_formKey.currentState?.validate() ?? false) {
      final userProfile = UserProfileDto(
        username: _nameController.text,
        firstName: _firstNameController.text,
        lastName: _lastNameController.text,
        email: _emailController.text,
        phone: _phoneController.text,
      );

      if (!_profileHasChanges) {
        _showMessage(AppStrings.noProfileChangesMessage);
        return;
      }

      context.read<ProfileCubit>().doIntent(
        UpdateUserProfile(userProfile: userProfile),
      );
    } else {
      _showMessage(AppStrings.invalidFormMessage);
    }
  }

  bool get _profileHasChanges =>
      _nameController.text != (_initialUserProfile.username ?? '') ||
      _firstNameController.text != (_initialUserProfile.firstName ?? '') ||
      _lastNameController.text != (_initialUserProfile.lastName ?? '') ||
      _emailController.text != (_initialUserProfile.email ?? '') ||
      _phoneController.text != (_initialUserProfile.phone ?? '');

  void _onProfileFormChanged() {
    final hasChanges = _profileHasChanges;
    if (hasChanges != _hasProfileChanges) {
      setState(() => _hasProfileChanges = hasChanges);
    }
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ProfileCubit, ProfileState>(
      listenWhen: (previous, current) =>
          previous.updateProfileState != current.updateProfileState,
      builder: (context, state) {
        final cubit = context.read<ProfileCubit>();

        if (state.userProfileState.isLoading ||
            (state.userProfileState.data == null &&
                state.userProfileState.errorMessage == null)) {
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
        } else if (state.userProfileState.errorMessage != null) {
          return StateView(
            title: state.userProfileState.errorMessage ?? 'An error occurred',
          );
        } else {
          if (!_didInitializeProfile) {
            _initialUserProfile = cubit.initialUserProfile;
            _nameController.text = _initialUserProfile.username ?? '';
            _firstNameController.text = _initialUserProfile.firstName ?? '';
            _lastNameController.text = _initialUserProfile.lastName ?? '';
            _emailController.text = _initialUserProfile.email ?? '';
            _phoneController.text = _initialUserProfile.phone ?? '';
            _didInitializeProfile = true;
          }

          return SingleChildScrollView(
            padding: EdgeInsets.fromLTRB(20.w, 8.h, 20.w, 32.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Stack(
                      alignment: Alignment.bottomRight,
                      children: [
                        Container(
                          width: 72.r,
                          height: 72.r,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: AppColors.paperTint,
                            border: Border.all(color: AppColors.rule),
                          ),
                          child: Icon(
                            Icons.person_outline,
                            size: 32.sp,
                            color: AppColors.inkSoft,
                          ),
                        ),
                        Transform.translate(
                          offset: Offset(4.w, 4.h),
                          child: SizedBox(
                            width: 26.r,
                            height: 26.r,
                            child: FloatingActionButton(
                              heroTag: 'profile-photo',
                              elevation: 0,
                              onPressed: () {},
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8.r),
                              ),
                              child: Icon(
                                Icons.camera_alt_outlined,
                                size: 14.sp,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    Gap(16.w),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            _nameController.text.isEmpty
                                ? AppStrings.profile
                                : _nameController.text,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: AppText.title.copyWith(fontSize: 21.sp),
                          ),
                          Gap(4.h),
                          Text(
                            _emailController.text,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: AppText.small.copyWith(fontSize: 12.5.sp),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                Gap(26.h),
                const SectionLabel('Account'),
                Gap(18.h),
                Form(
                  key: _formKey,
                  onChanged: _onProfileFormChanged,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      TextFormField(
                        validator: AppValidators.validateRequired,
                        controller: _nameController,
                        decoration: const InputDecoration(
                          labelText: AppStrings.username,
                        ),
                      ),
                      Gap(18.h),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: TextFormField(
                              validator: AppValidators.validateRequired,
                              controller: _firstNameController,
                              decoration: const InputDecoration(
                                labelText: AppStrings.firstName,
                              ),
                            ),
                          ),
                          Gap(18.w),
                          Expanded(
                            child: TextFormField(
                              validator: AppValidators.validateRequired,
                              controller: _lastNameController,
                              decoration: const InputDecoration(
                                labelText: AppStrings.lastName,
                              ),
                            ),
                          ),
                        ],
                      ),
                      Gap(18.h),
                      TextFormField(
                        validator: AppValidators.validateEmail,
                        controller: _emailController,
                        decoration: const InputDecoration(
                          labelText: AppStrings.email,
                        ),
                      ),
                      Gap(18.h),
                      TextFormField(
                        validator: AppValidators.validatePhoneNumber,
                        controller: _phoneController,
                        decoration: const InputDecoration(
                          labelText: AppStrings.phoneNumber,
                        ),
                      ),
                      Gap(18.h),
                      TextFormField(
                        obscureText: true,
                        obscuringCharacter: '★',
                        readOnly: true,
                        initialValue: AppStrings.password,
                        style: AppText.body.copyWith(
                          fontSize: 14.sp,
                          color: AppColors.inkSoft,
                        ),
                        decoration: InputDecoration(
                          labelText: AppStrings.password,
                          suffix: GestureDetector(
                            onTap: () => context.push(AppRoutes.changePassword),
                            child: Text(
                              AppStrings.change,
                              style: AppText.small.copyWith(
                                fontSize: 13.sp,
                                fontWeight: FontWeight.w600,
                                color: AppColors.ink,
                                decoration: TextDecoration.underline,
                                decorationColor: AppColors.inkFaint,
                              ),
                            ),
                          ),
                        ),
                      ),
                      Gap(28.h),
                      ElevatedButton(
                        onPressed:
                            !_hasProfileChanges ||
                                state.updateProfileState.isLoading
                            ? null
                            : _submitUpdate,
                        child: state.updateProfileState.isLoading
                            ? SizedBox(
                                height: 18.h,
                                width: 18.h,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  color: AppColors.paper,
                                ),
                              )
                            : const Text(AppStrings.update),
                      ),
                    ],
                  ),
                ),
                LogoutSection(email: _emailController.text),
              ],
            ),
          );
        }
      },
      listener: (context, state) {
        if (state.updateProfileState.errorMessage != null) {
          _showMessage(state.updateProfileState.errorMessage!);
        }
        if (state.updateProfileState.data != null) {
          _initialUserProfile = context.read<ProfileCubit>().initialUserProfile;
          _hasProfileChanges = false;
          _showMessage(AppStrings.profileUpdateSuccessMessage);
        }
      },
    );
  }
}
