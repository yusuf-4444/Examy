import 'package:examy_app/config/base_response/base_response.dart';
import 'package:examy_app/features/auth/domain/entities/auth_user_entity.dart';
import 'package:examy_app/features/auth/sign_in/domain/entities/sign_in_entity.dart';

abstract interface class SignInRepo {
  Future<BaseResponse<AuthUserEntity>> signIn(SignInEntity entity);
}
