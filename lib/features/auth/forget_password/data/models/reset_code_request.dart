class ResetCodeRequest {
  final String resetCode;

  const ResetCodeRequest({required this.resetCode});

  Map<String, dynamic> toJson() => {'resetCode': resetCode};
}
