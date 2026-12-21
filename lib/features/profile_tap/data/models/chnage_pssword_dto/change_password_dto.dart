class ChangePasswordDto {
  ChangePasswordDto({
    required this.oldPassword,
    required this.newPassword,
    required this.confirmPassword,
  });
  final String oldPassword;
  final String newPassword;
  final String confirmPassword;

  Map<String, dynamic> toJson() {
    return {
      'oldPassword': oldPassword,
      'password': newPassword,
      'rePassword': confirmPassword,
    };
  }
}
