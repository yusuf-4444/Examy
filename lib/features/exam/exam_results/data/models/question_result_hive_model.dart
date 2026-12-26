import 'package:hive_ce/hive_ce.dart';

part 'question_result_hive_model.g.dart';

@HiveType(typeId: 1)
class QuestionResultHiveModel {
  @HiveField(0)
  final String questionId;

  @HiveField(1)
  final String questionText;

  @HiveField(2)
  final String correctAnswer;

  @HiveField(3)
  final String userAnswer;

  @HiveField(4)
  final bool isCorrect;

  @HiveField(5)
  final Map<String, String> answerTexts;

  const QuestionResultHiveModel({
    required this.questionId,
    required this.questionText,
    required this.correctAnswer,
    required this.userAnswer,
    required this.isCorrect,
    required this.answerTexts,
  });
}
