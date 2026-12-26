import 'package:examy_app/features/auth/logout/api/api_client/logout_api_client.dart';
import 'package:examy_app/features/auth/logout/data/data_source/logout_remote_data_source.dart';
import 'package:examy_app/features/auth/logout/data/models/logout_response.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: LogoutRemoteDataSource)
class LogoutRemoteDataSourceImpl implements LogoutRemoteDataSource {
  const LogoutRemoteDataSourceImpl(this._apiClient);

  final LogoutApiClient _apiClient;

  @override
  Future<LogoutResponse> logout() => _apiClient.logout();
}
