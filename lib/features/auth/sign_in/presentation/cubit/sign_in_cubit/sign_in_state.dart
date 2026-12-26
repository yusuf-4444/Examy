import 'package:examy_app/config/base_state/base_state.dart';
import 'package:examy_app/features/auth/domain/entities/auth_user_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'sign_in_state.freezed.dart';

@freezed
abstract class SignInState with _$SignInState {
  const factory SignInState({
    @Default(BaseState<AuthUserEntity>()) BaseState<AuthUserEntity> signInState,
  }) = _SignInState;
}
