import 'package:examy_app/config/base_response/base_response.dart';
import 'package:examy_app/config/network/safe_api_call.dart';
import 'package:examy_app/features/auth/data/models/auth_response.dart';
import 'package:examy_app/features/auth/sign_up/api/api_client/sign_up_api_client.dart';
import 'package:examy_app/features/auth/sign_up/data/data_source/sign_up_remote_data_source.dart';
import 'package:examy_app/features/auth/sign_up/data/models/sign_up_request_model.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: SignUpRemoteDataSource)
class SignUpRemoteDataSourceImpl implements SignUpRemoteDataSource {
  final SignUpApiClient _signUpApiClient;

  SignUpRemoteDataSourceImpl({required this._signUpApiClient});

  @override
  Future<BaseResponse<AuthResponse>> signUp(SignUpRequestModel body) async {
    return safeCallApi(() => _signUpApiClient.signUp(body));
  }
}
