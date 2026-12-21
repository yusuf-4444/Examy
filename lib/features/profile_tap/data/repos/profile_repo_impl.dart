import 'package:examy_app/config/dio_module/auth_interceptor.dart';
import 'package:examy_app/config/network/safe_api_call.dart';
import 'package:examy_app/config/services/token_service.dart';
import 'package:injectable/injectable.dart';

import '../../../../config/base_response/base_response.dart';
import '../../domain/entity/change_pssword_entity.dart';
import '../../domain/entity/profile_entity.dart';
import '../../domain/repos/profile_repo_contract.dart';
import '../data_source/profile_remote_data_source/profile_remote_data_source_contract.dart';

@Injectable(as: ProfileRepoContract)
class ProfileRepoImpl implements ProfileRepoContract {
  const ProfileRepoImpl(
    this._remoteDataSource,
    this._tokenService,
    this._authInterceptor,
  );

  final ProfileRemoteDataSourceContract _remoteDataSource;
  final TokenService _tokenService;
  final AuthInterceptor _authInterceptor;

  @override
  Future<BaseResponse<ChangePasswordEntity>> changeUserPassword(
    Map<String, dynamic> passwordData,
  ) {
    return safeCallApi(() async {
      final response = await _remoteDataSource.changePassword(passwordData);
      final token = response.token;
      if (token != null && token.isNotEmpty) {
        _authInterceptor.setToken(token);
        await _tokenService.saveToken(token);
      }
      return response.toEntity();
    });
  }

  @override
  Future<BaseResponse<ProfileEntity>> getUserProfile() {
    return safeCallApi(() async {
      final response = await _remoteDataSource.getUserProfile();
      final user = response.user;
      if (user == null) {
        throw const FormatException('Profile response did not contain a user');
      }
      return user.toEntity();
    });
  }

  @override
  Future<BaseResponse<ProfileEntity>> updateUserProfile(
    Map<String, dynamic> updateData,
  ) {
    return safeCallApi(() async {
      final response = await _remoteDataSource.updateUserProfile(updateData);
      final user = response.user;
      if (user == null) {
        throw const FormatException('Profile response did not contain a user');
      }
      return user.toEntity();
    });
  }
}
