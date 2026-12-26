import 'package:examy_app/config/base_state/base_state.dart';
import 'package:examy_app/features/auth/domain/entities/auth_user_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'sign_up_state.freezed.dart';

@freezed
abstract class SignUpState with _$SignUpState {
  const factory SignUpState({
    @Default(BaseState<AuthUserEntity>()) BaseState<AuthUserEntity> signUpState,
  }) = _SignUpState;
}
