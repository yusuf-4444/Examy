class SubmittedAnswerDto {
  const SubmittedAnswerDto({
    required this.questionId,
    required this.selectedAnswer,
  });

  final String questionId;
  final String selectedAnswer;

  Map<String, dynamic> toJson() {
    return {'questionId': questionId, 'correct': selectedAnswer};
  }

  factory SubmittedAnswerDto.fromJson(Map<String, dynamic> json) {
    return SubmittedAnswerDto(
      questionId: json['questionId'] as String,
      selectedAnswer: json['correct'] as String,
    );
  }
}
