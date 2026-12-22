import 'package:examy_app/config/base_state/base_state.dart';
import 'package:examy_app/features/profile_tap/domain/entity/change_pssword_entity.dart';
import 'package:examy_app/features/profile_tap/domain/entity/profile_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'profile_state.freezed.dart';

@freezed
abstract class ProfileState with _$ProfileState {
  const factory ProfileState({
    @Default(BaseState<ChangePasswordEntity>())
    BaseState<ChangePasswordEntity> changePasswordState,
    @Default(BaseState<ProfileEntity>())
    BaseState<ProfileEntity> userProfileState,
    @Default(BaseState<ProfileEntity>())
    BaseState<ProfileEntity> updateProfileState,
  }) = _ProfileState;
}
