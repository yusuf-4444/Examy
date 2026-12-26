import 'package:examy_app/config/base_response/base_response.dart';
import 'package:examy_app/config/network/safe_api_call.dart';
import 'package:examy_app/features/auth/data/models/auth_response.dart';
import 'package:examy_app/features/auth/sign_in/api/api_client/sign_in_api_client.dart';
import 'package:examy_app/features/auth/sign_in/data/data_source/sign_in_remote_data_source.dart';
import 'package:examy_app/features/auth/sign_in/data/models/sign_in_request.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: SignInRemoteDataSource)
class SignInRemoteDataSourceImpl implements SignInRemoteDataSource {
  final SignInApiClient _signInApiClient;

  SignInRemoteDataSourceImpl({required this._signInApiClient});

  @override
  Future<BaseResponse<AuthResponse>> signIn(SignInRequest body) async {
    return safeCallApi(() => _signInApiClient.signIn(body));
  }
}
