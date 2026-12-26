import 'package:examy_app/config/base_response/base_response.dart';
import 'package:examy_app/features/auth/logout/domain/usecase/logout_usecase.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import 'logout_state.dart';

@injectable
class LogoutViewModel extends Cubit<LogoutState> {
  LogoutViewModel(this._logoutUsecase) : super(const LogoutState());

  final LogoutUsecase _logoutUsecase;

  Future<void> logout() async {
    if (state.isLoading) return;

    emit(state.copyWith(isLoading: true, clearError: true));

    final response = await _logoutUsecase();

    switch (response) {
      case SuccessBaseResponse():
        emit(const LogoutState(isLoggedOut: true));
      case ErrorBaseResponse(:final errMessage):
        emit(LogoutState(errorMessage: errMessage));
    }
  }
}
