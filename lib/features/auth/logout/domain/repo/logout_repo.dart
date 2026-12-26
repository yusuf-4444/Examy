import 'package:examy_app/config/base_response/base_response.dart';

abstract interface class LogoutRepo {
  Future<BaseResponse<void>> logout();
}
