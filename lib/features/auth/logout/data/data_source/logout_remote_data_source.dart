import 'package:examy_app/features/auth/logout/data/models/logout_response.dart';

abstract interface class LogoutRemoteDataSource {
  Future<LogoutResponse> logout();
}
