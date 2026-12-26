import 'package:examy_app/config/base_response/base_response.dart';
import 'package:examy_app/features/auth/data/models/auth_response.dart';
import 'package:examy_app/features/auth/sign_in/data/models/sign_in_request.dart';

abstract interface class SignInRemoteDataSource {
  Future<BaseResponse<AuthResponse>> signIn(SignInRequest body);
}
