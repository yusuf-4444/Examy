import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../../config/router/app_routes.dart';
import '../../../../../core/constants/ui_strings.dart';
import '../../../../../core/validators/app_validators.dart';
import '../../../data/models/user_info_response/user.dart';
import '../../view_models/profile_cubit/profile_cubit.dart';
import '../../view_models/profile_cubit/profile_events.dart';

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
          return const Center(
            child: CircularProgressIndicator(),
          );
        } else if (state.userProfileState.errorMessage != null) {
          return Column(
            children: [
              Icon(Icons.error, size: 48.h, color: Colors.red),
              SizedBox(height: 8.h),
              Text(
                state.userProfileState.errorMessage ?? 'An error occurred',
                style: Theme.of(context).textTheme.titleMedium,
              ),
            ],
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
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Padding(
                    padding: EdgeInsets.only(bottom: 24.h),
                    child: Stack(
                      alignment: Alignment.bottomRight,
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(81.r),
                          child: CircleAvatar(
                            radius: 81.r,
                            child: Icon(Icons.person, size: 64.r),
                          ),
                        ),
                        FloatingActionButton.small(
                          onPressed: () {},
                          child: Icon(
                            Icons.camera_alt_outlined,
                            size: 20.h,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Form(
                    key: _formKey,
                    onChanged: _onProfileFormChanged,
                    child: Column(
                      spacing: 24.h,
                      children: [
                        TextFormField(
                          validator: AppValidators.validateRequired,
                          controller: _nameController,

                          decoration: const InputDecoration(
                            labelText: AppStrings.username,
                          ),
                        ),
                        Row(
                          spacing: 16.w,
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
                        TextFormField(
                          validator: AppValidators.validateEmail,
                          controller: _emailController,
                          decoration: const InputDecoration(
                            labelText: AppStrings.email,
                          ),
                        ),
                        TextFormField(
                          obscureText: true,
                          obscuringCharacter: '★',
                          readOnly: true,
                          initialValue: AppStrings.password,
                          style: Theme.of(context).textTheme.bodySmall,
                          decoration: InputDecoration(
                            labelText: AppStrings.password,

                            suffix: GestureDetector(
                              onTap: () {
                                // Handle change password action
                                context.push(AppRoutes.changePassword);
                              },
                              child: Text(
                                AppStrings.change,
                                style: TextStyle(
                                  color: Theme.of(context).colorScheme.primary,
                                ),
                              ),
                            ),
                          ),
                        ),
                        TextFormField(
                          validator: AppValidators.validatePhoneNumber,
                          controller: _phoneController,
                          decoration: const InputDecoration(
                            labelText: AppStrings.phoneNumber,
                          ),
                        ),

                        ElevatedButton(
                          onPressed:
                              !_hasProfileChanges ||
                                  state.updateProfileState.isLoading
                              ? null
                              : _submitUpdate,
                          child: state.updateProfileState.isLoading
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
                ],
              ),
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
