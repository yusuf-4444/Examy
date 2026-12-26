import 'package:dio/dio.dart';
import 'package:examy_app/core/constants/app_endpoints.dart';
import 'package:injectable/injectable.dart';
import 'package:retrofit/error_logger.dart';
import 'package:retrofit/http.dart';

import '../../data/models/change_password_response/change_password_response.dart';
import '../../data/models/user_info_response/user_info_response.dart';

part 'profile_api_client.g.dart';

@LazySingleton()
@RestApi()
abstract class ProfileApiClient {
  @factoryMethod
  factory ProfileApiClient(Dio dio) = _ProfileApiClient;

  @GET(AppEndpoints.profileDataEndpoint)
  Future<UserInfoResponse> getUserProfile();

  @PUT(AppEndpoints.editProfileEndpoint)
  Future<UserInfoResponse> updateUserProfile(
    @Body() Map<String, dynamic> updateData,
  );
  @PATCH(AppEndpoints.changePasswordEndpoint)
  Future<ChangePasswordResponse> changePassword(
    @Body() Map<String, dynamic> passwordData,
  );
}
