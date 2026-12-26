import 'package:examy_app/config/base_response/base_response.dart';
import 'package:examy_app/features/auth/data/models/auth_response.dart';
import 'package:examy_app/features/auth/sign_up/data/models/sign_up_request_model.dart';

abstract interface class SignUpRemoteDataSource {
  Future<BaseResponse<AuthResponse>> signUp(SignUpRequestModel body);
}
