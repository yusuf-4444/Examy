import 'package:examy_app/config/base_response/base_response.dart';
import 'package:examy_app/config/base_state/base_state.dart';
import 'package:examy_app/features/auth/domain/entities/auth_user_entity.dart';
import 'package:examy_app/features/auth/sign_up/domain/entities/sign_up_entity_request.dart';
import 'package:examy_app/features/auth/sign_up/domain/usecase/sign_up_usecase.dart';
import 'package:examy_app/features/auth/sign_up/presentation/cubit/sign_up_cubit/sign_up_event.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import 'sign_up_state.dart';

@injectable
class SignUpViewModel extends Cubit<SignUpState> {
  final SignUpUsecase _signUpUsecase;

  SignUpViewModel({required this._signUpUsecase}) : super(const SignUpState());

  void doEvent(SignUpEvent event) {
    switch (event) {
      case SignUp(:final signUpRequest):
        _signUp(
          SignUpEntityRequest(
            username: signUpRequest.username,
            firstName: signUpRequest.firstName,
            lastName: signUpRequest.lastName,
            email: signUpRequest.email,
            password: signUpRequest.password,
            rePassword: signUpRequest.rePassword,
            phoneNumber: signUpRequest.phoneNumber,
          ),
        );
    }
  }

  Future<void> _signUp(SignUpEntityRequest signUpEntity) async {
    emit(
      state.copyWith(
        signUpState: const BaseState<AuthUserEntity>(isLoading: true),
      ),
    );

    final response = await _signUpUsecase.signUp(
      username: signUpEntity.username,
      firstName: signUpEntity.firstName,
      lastName: signUpEntity.lastName,
      email: signUpEntity.email,
      password: signUpEntity.password,
      rePassword: signUpEntity.rePassword,
      phoneNumber: signUpEntity.phoneNumber,
    );

    switch (response) {
      case SuccessBaseResponse(:final data):
        emit(
          state.copyWith(
            signUpState: BaseState<AuthUserEntity>(
              data: data,
              isLoading: false,
            ),
          ),
        );
      case ErrorBaseResponse(:final errMessage):
        emit(
          state.copyWith(
            signUpState: BaseState<AuthUserEntity>(
              isLoading: false,
              errorMessage: errMessage,
            ),
          ),
        );
    }
  }
}
