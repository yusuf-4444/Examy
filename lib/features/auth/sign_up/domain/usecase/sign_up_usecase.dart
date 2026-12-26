import 'package:examy_app/config/base_response/base_response.dart';
import 'package:examy_app/features/auth/domain/entities/auth_user_entity.dart';
import 'package:examy_app/features/auth/sign_up/domain/entities/sign_up_entity_request.dart';
import 'package:examy_app/features/auth/sign_up/domain/repo/sign_up_repo.dart';
import 'package:injectable/injectable.dart';

@injectable
class SignUpUsecase {
  final SignUpRepo _signUpRepo;

  SignUpUsecase({required this._signUpRepo});

  Future<BaseResponse<AuthUserEntity>> signUp({
    required String username,
    required String firstName,
    required String lastName,
    required String email,
    required String password,
    required String rePassword,
    required String phoneNumber,
  }) async {
    final entity = SignUpEntityRequest(
      username: username,
      firstName: firstName,
      lastName: lastName,
      email: email,
      password: password,
      rePassword: rePassword,
      phoneNumber: phoneNumber,
    );

    return await _signUpRepo.signUp(entity);
  }
}
