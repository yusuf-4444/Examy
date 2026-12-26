import 'package:dio/dio.dart';
import 'package:examy_app/core/constants/app_endpoints.dart';
import 'package:examy_app/features/auth/logout/data/models/logout_response.dart';
import 'package:injectable/injectable.dart';
import 'package:retrofit/retrofit.dart';

part 'logout_api_client.g.dart';

@LazySingleton()
@RestApi()
abstract class LogoutApiClient {
  @factoryMethod
  factory LogoutApiClient(Dio dio) = _LogoutApiClient;

  /// No body and no parameters: the token travels in the header that the
  /// auth interceptor already attaches to every request.
  @GET(AppEndpoints.logoutEndpoint)
  Future<LogoutResponse> logout();
}
