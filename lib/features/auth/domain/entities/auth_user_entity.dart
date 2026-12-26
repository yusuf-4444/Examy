import 'package:freezed_annotation/freezed_annotation.dart';

part 'auth_user_entity.freezed.dart';

@freezed
abstract class AuthUserEntity with _$AuthUserEntity {
  const factory AuthUserEntity({
    required String id,
    required String username,
    required String firstName,
    required String lastName,
    required String email,
    required String phone,
    required String role,
    required bool isVerified,
    required String createdAt,
  }) = _AuthUserEntity;
}
