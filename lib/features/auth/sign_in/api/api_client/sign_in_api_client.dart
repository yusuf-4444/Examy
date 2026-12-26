import 'package:dio/dio.dart';
import 'package:examy_app/core/constants/app_endpoints.dart';
import 'package:examy_app/features/auth/data/models/auth_response.dart';
import 'package:examy_app/features/auth/sign_in/data/models/sign_in_request.dart';
import 'package:injectable/injectable.dart';
import 'package:retrofit/retrofit.dart';

part 'sign_in_api_client.g.dart';

@Injectable()
@RestApi()
abstract class SignInApiClient {
  @factoryMethod
  factory SignInApiClient(Dio dio) = _SignInApiClient;

  @POST(AppEndpoints.signInEndpoint)
  Future<AuthResponse> signIn(@Body() SignInRequest body);
}
