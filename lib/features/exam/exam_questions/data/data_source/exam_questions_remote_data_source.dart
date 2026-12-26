import 'package:examy_app/features/exam/exam_questions/data/models/questions_response_dto.dart';

abstract interface class ExamQuestionsRemoteDataSource {
  Future<QuestionsResponseDto> getExamQuestions(String examId);
}
