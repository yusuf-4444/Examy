import 'package:examy_app/config/base_response/base_response.dart';
import 'package:examy_app/features/auth/domain/entities/auth_user_entity.dart';
import 'package:examy_app/features/auth/sign_up/domain/entities/sign_up_entity_request.dart';

abstract interface class SignUpRepo {
  Future<BaseResponse<AuthUserEntity>> signUp(SignUpEntityRequest entity);
}
