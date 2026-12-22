import 'package:examy_app/config/base_response/base_response.dart';
import 'package:examy_app/config/base_state/base_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../data/models/chnage_pssword_dto/change_password_dto.dart';
import '../../../data/models/user_info_response/user.dart';
import '../../../domain/entity/change_pssword_entity.dart';
import '../../../domain/entity/profile_entity.dart';
import '../../../domain/use_cases/change_passowrd_usecase.dart';
import '../../../domain/use_cases/get_user_info_usecase.dart';
import '../../../domain/use_cases/update_user_info_use_case.dart';
import 'profile_events.dart';
import 'profile_state.dart';

@injectable
class ProfileCubit extends Cubit<ProfileState> {
  ProfileCubit(
    this._changePassowrdUsecase,
    this._getUserInfoUsecase,
    this._updateUserInfoUsecase,
  ) : super(const ProfileState());

  final ChangePassowrdUsecase _changePassowrdUsecase;
  final GetUserInfoUsecase _getUserInfoUsecase;
  final UpdateUserInfoUsecase _updateUserInfoUsecase;
  late UserProfileDto initialUserProfile;

  Future<void> doIntent(ProfileEvents event) async {
    switch (event) {
      case LoadUserProfile():
        await _getUserProfile();
      case UpdateUserProfile():
        await _changeUserProfile(event.userProfile);
      case ChangeUserPassword():
        await _changeUserPassword(event.changeUserPassword);
    }
  }

  Future<void> _changeUserPassword(ChangePasswordDto passwordData) async {
    emit(
      state.copyWith(
        changePasswordState: state.changePasswordState.copyWith(
          isLoading: true,
          clearError: true,
        ),
      ),
    );
    final response = await _changePassowrdUsecase(passwordData: passwordData);
    switch (response) {
      case SuccessBaseResponse<ChangePasswordEntity>(:final data):
        emit(
          state.copyWith(
            changePasswordState: state.changePasswordState.copyWith(
              data: data,
              isLoading: false,
              clearError: true,
            ),
          ),
        );
      case ErrorBaseResponse<ChangePasswordEntity>(:final errMessage):
        emit(
          state.copyWith(
            changePasswordState: state.changePasswordState.copyWith(
              errorMessage: errMessage,
              isLoading: false,
            ),
          ),
        );
    }
  }

  Future<void> _getUserProfile() async {
    emit(
      state.copyWith(
        userProfileState: state.userProfileState.copyWith(
          isLoading: true,
          clearError: true,
        ),
      ),
    );
    final response = await _getUserInfoUsecase();
    switch (response) {
      case SuccessBaseResponse<ProfileEntity>(:final data):
        initialUserProfile = data.toDto();
        emit(
          state.copyWith(
            userProfileState: state.userProfileState.copyWith(
              data: data,
              isLoading: false,
              clearError: true,
            ),
          ),
        );
      case ErrorBaseResponse<ProfileEntity>(:final errMessage):
        emit(
          state.copyWith(
            userProfileState: state.userProfileState.copyWith(
              errorMessage: errMessage,
              isLoading: false,
            ),
          ),
        );
    }
  }

  Future<void> _changeUserProfile(UserProfileDto userProfileData) async {
    emit(state.copyWith(updateProfileState: const BaseState(isLoading: true)));
    final response = await _updateUserInfoUsecase(userProfileData.toEntity());
    switch (response) {
      case SuccessBaseResponse<ProfileEntity>(:final data):
        initialUserProfile = data.toDto();
        emit(state.copyWith(updateProfileState: BaseState(data: data)));
      case ErrorBaseResponse<ProfileEntity>(:final errMessage):
        emit(
          state.copyWith(
            updateProfileState: BaseState(errorMessage: errMessage),
          ),
        );
    }
  }
}
