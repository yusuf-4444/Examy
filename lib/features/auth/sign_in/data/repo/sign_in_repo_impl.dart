import 'package:examy_app/config/base_response/base_response.dart';
import 'package:examy_app/config/dio_module/auth_interceptor.dart';
import 'package:examy_app/config/services/token_service.dart';
import 'package:examy_app/core/constants/app_endpoints.dart';
import 'package:examy_app/features/auth/domain/entities/auth_user_entity.dart';
import 'package:examy_app/features/auth/sign_in/data/data_source/sign_in_remote_data_source.dart';
import 'package:examy_app/features/auth/sign_in/data/models/sign_in_request.dart';
import 'package:examy_app/features/auth/sign_in/domain/entities/sign_in_entity.dart';
import 'package:examy_app/features/auth/sign_in/domain/repo/sign_in_repo.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: SignInRepo)
class SignInRepoImpl implements SignInRepo {
  final SignInRemoteDataSource _remoteDataSource;
  final TokenService _tokenService;
  final AuthInterceptor _authInterceptor;

  SignInRepoImpl({
    required this._remoteDataSource,
    required this._tokenService,
    required this._authInterceptor,
  });

  @override
  Future<BaseResponse<AuthUserEntity>> signIn(SignInEntity entity) async {
    final body = SignInRequest(email: entity.email, password: entity.password);

    final response = await _remoteDataSource.signIn(body);

    switch (response) {
      case SuccessBaseResponse(:final data):
        final token = data.token;
        final user = data.user;
        if (token == null || token.isEmpty || user == null) {
          return ErrorBaseResponse.fromErrorMsg(AppEndpoints.genericErrorMsg);
        }

        _authInterceptor.setToken(token);

        await _tokenService.saveToken(token, remember: entity.rememberMe);

        return SuccessBaseResponse(data: user.toEntity());
      case ErrorBaseResponse(:final errMessage):
        return ErrorBaseResponse.fromErrorMsg(errMessage);
    }
  }
}
