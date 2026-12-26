import 'package:examy_app/config/base_response/base_response.dart';
import 'package:examy_app/features/auth/domain/entities/auth_user_entity.dart';
import 'package:examy_app/features/auth/sign_in/domain/entities/sign_in_entity.dart';
import 'package:examy_app/features/auth/sign_in/domain/repo/sign_in_repo.dart';
import 'package:injectable/injectable.dart';

@injectable
class SignInUsecase {
  final SignInRepo _signInRepo;

  SignInUsecase({required this._signInRepo});

  Future<BaseResponse<AuthUserEntity>> signIn({
    required String email,
    required String password,
    required bool rememberMe,
  }) async {
    final entity = SignInEntity(
      email: email,
      password: password,
      rememberMe: rememberMe,
    );

    return await _signInRepo.signIn(entity);
  }
}
