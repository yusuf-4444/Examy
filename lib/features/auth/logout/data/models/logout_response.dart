/// The logout endpoint answers with one line, `{"message": "success"}`.
/// The model stays a plain class with a hand-written `fromJson`: nothing here
/// needs generated code.
class LogoutResponse {
  const LogoutResponse({this.message});

  final String? message;

  factory LogoutResponse.fromJson(Map<String, dynamic> json) =>
      LogoutResponse(message: json['message'] as String?);
}
