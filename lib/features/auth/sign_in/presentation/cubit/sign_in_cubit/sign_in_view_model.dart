import 'package:examy_app/config/base_response/base_response.dart';
import 'package:examy_app/config/base_state/base_state.dart';
import 'package:examy_app/features/auth/domain/entities/auth_user_entity.dart';
import 'package:examy_app/features/auth/sign_in/domain/usecase/sign_in_usecase.dart';
import 'package:examy_app/features/auth/sign_in/presentation/cubit/sign_in_cubit/sign_in_event.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import 'sign_in_state.dart';

@injectable
class SignInViewModel extends Cubit<SignInState> {
  final SignInUsecase _signInUsecase;

  SignInViewModel({required this._signInUsecase}) : super(const SignInState());

  void doEvent(SignInEvent event) {
    switch (event) {
      case SignIn(:final email, :final password, :final rememberMe):
        _signIn(email, password, rememberMe);
    }
  }

  Future<void> _signIn(String email, String password, bool rememberMe) async {
    emit(
      state.copyWith(
        signInState: const BaseState<AuthUserEntity>(isLoading: true),
      ),
    );

    final response = await _signInUsecase.signIn(
      email: email,
      password: password,
      rememberMe: rememberMe,
    );

    switch (response) {
      case SuccessBaseResponse(:final data):
        emit(
          state.copyWith(
            signInState: BaseState<AuthUserEntity>(
              data: data,
              isLoading: false,
            ),
          ),
        );
      case ErrorBaseResponse(:final errMessage):
        emit(
          state.copyWith(
            signInState: BaseState<AuthUserEntity>(
              isLoading: false,
              errorMessage: errMessage,
            ),
          ),
        );
    }
  }
}
