import 'package:examy_app/config/base_response/base_response.dart';
import 'package:examy_app/features/auth/logout/domain/repo/logout_repo.dart';
import 'package:injectable/injectable.dart';

@injectable
class LogoutUsecase {
  const LogoutUsecase(this._logoutRepo);

  final LogoutRepo _logoutRepo;

  Future<BaseResponse<void>> call() => _logoutRepo.logout();
}
