import 'package:examy_app/features/auth/sign_up/domain/entities/sign_up_entity_request.dart';

sealed class SignUpEvent {}

class SignUp extends SignUpEvent {
  final SignUpEntityRequest signUpRequest;

  SignUp({required this.signUpRequest});
}
