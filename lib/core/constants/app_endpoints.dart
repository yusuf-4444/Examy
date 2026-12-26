abstract class AppEndpoints {
  static const String baseUrl = 'https://exam.elevateegy.com';
  static const String forgetPasswordEndpoint = '/api/v1/auth/forgotPassword';
  static const String verifyResetCode = '/api/v1/auth/verifyResetCode';
  static const String resetPasswordEndpoint = '/api/v1/auth/resetPassword';
  static const String signInEndpoint = '/api/v1/auth/signin';
  static const String signUpEndpoint = '/api/v1/auth/signup';
  static const String logoutEndpoint = '/api/v1/auth/logout';
  static const String profileDataEndpoint = '/api/v1/auth/profileData';
  static const String editProfileEndpoint = '/api/v1/auth/editProfile';
  static const String changePasswordEndpoint = '/api/v1/auth/changePassword';

  /// The endpoints where a 401 means a wrong password or an invalid code, not
  /// an expired session. AuthInterceptor leaves these to their own screens.
  static const List<String> credentialEndpoints = [
    signInEndpoint,
    signUpEndpoint,
    forgetPasswordEndpoint,
    verifyResetCode,
    resetPasswordEndpoint,
  ];

  static const String genericErrorMsg =
      'Something went wrong. Please try again later.';
  static const String examQuestionsEndpoint = '/api/v1/questions';
  static const String checkAnswersEndpoint = '/api/v1/questions/check';
  static const String subjectsEndpoint = '/api/v1/subjects';
  static const String examsEndpoint = '/api/v1/exams';
}
