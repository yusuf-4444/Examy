import 'package:examy_app/config/base_response/base_response.dart';
import 'package:examy_app/config/dio_module/auth_interceptor.dart';
import 'package:examy_app/config/network/safe_api_call.dart';
import 'package:examy_app/config/services/token_service.dart';
import 'package:examy_app/features/auth/logout/data/data_source/logout_remote_data_source.dart';
import 'package:examy_app/features/auth/logout/domain/repo/logout_repo.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: LogoutRepo)
class LogoutRepoImpl implements LogoutRepo {
  const LogoutRepoImpl(
    this._remoteDataSource,
    this._tokenService,
    this._authInterceptor,
  );

  final LogoutRemoteDataSource _remoteDataSource;
  final TokenService _tokenService;
  final AuthInterceptor _authInterceptor;

  @override
  Future<BaseResponse<void>> logout() async {
    final response = await safeCallApi(() => _remoteDataSource.logout());

    switch (response) {
      case ErrorBaseResponse(:final errMessage):
        // The server refused or the call never landed, so the session stays
        // exactly as it was. Clearing the token here would sign him out
        // silently and leave him guessing what happened.
        return ErrorBaseResponse<void>.fromErrorMsg(errMessage);

      case SuccessBaseResponse(:final data):
        final message = data.message?.trim();
        if (message != null &&
            message.isNotEmpty &&
            message.toLowerCase() != 'success') {
          return ErrorBaseResponse<void>.fromErrorMsg(message);
        }

        await _tokenService.deleteToken();
        _authInterceptor.clearToken();
        return SuccessBaseResponse<void>(data: null);
    }
  }
}
