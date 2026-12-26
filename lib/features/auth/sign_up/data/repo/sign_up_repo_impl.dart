import 'package:examy_app/config/base_response/base_response.dart';
import 'package:examy_app/config/dio_module/auth_interceptor.dart';
import 'package:examy_app/config/services/token_service.dart';
import 'package:examy_app/core/constants/app_endpoints.dart';
import 'package:examy_app/features/auth/domain/entities/auth_user_entity.dart';
import 'package:examy_app/features/auth/sign_up/data/data_source/sign_up_remote_data_source.dart';
import 'package:examy_app/features/auth/sign_up/data/models/sign_up_request_model.dart';
import 'package:examy_app/features/auth/sign_up/domain/entities/sign_up_entity_request.dart';
import 'package:examy_app/features/auth/sign_up/domain/repo/sign_up_repo.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: SignUpRepo)
class SignUpRepoImpl implements SignUpRepo {
  final SignUpRemoteDataSource _remoteDataSource;
  final TokenService _tokenService;
  final AuthInterceptor _authInterceptor;

  SignUpRepoImpl({
    required this._remoteDataSource,
    required this._tokenService,
    required this._authInterceptor,
  });

  @override
  Future<BaseResponse<AuthUserEntity>> signUp(
    SignUpEntityRequest entity,
  ) async {
    final body = SignUpRequestModel(
      username: entity.username,
      firstName: entity.firstName,
      lastName: entity.lastName,
      email: entity.email,
      password: entity.password,
      rePassword: entity.rePassword,
      phone: entity.phoneNumber,
    );

    final response = await _remoteDataSource.signUp(body);

    switch (response) {
      case SuccessBaseResponse(:final data):
        final token = data.token;
        final user = data.user;
        if (token == null || token.isEmpty || user == null) {
          return ErrorBaseResponse.fromErrorMsg(AppEndpoints.genericErrorMsg);
        }

        _authInterceptor.setToken(token);

        await _tokenService.saveToken(token);

        return SuccessBaseResponse(data: user.toEntity());
      case ErrorBaseResponse(:final errMessage):
        return ErrorBaseResponse.fromErrorMsg(errMessage);
    }
  }
}
