import 'package:dio/dio.dart';
import 'package:examy_app/core/constants/app_endpoints.dart';
import 'package:examy_app/features/auth/data/models/auth_response.dart';
import 'package:examy_app/features/auth/sign_up/data/models/sign_up_request_model.dart';
import 'package:injectable/injectable.dart';
import 'package:retrofit/retrofit.dart';

part 'sign_up_api_client.g.dart';

@Injectable()
@RestApi()
abstract class SignUpApiClient {
  @factoryMethod
  factory SignUpApiClient(Dio dio) = _SignUpApiClient;

  @POST(AppEndpoints.signUpEndpoint)
  Future<AuthResponse> signUp(@Body() SignUpRequestModel body);
}
