import 'package:examy_app/config/base_response/base_response.dart';
import 'package:examy_app/features/exam/exam_questions/domain/entities/check_answers_request_entity.dart';
import 'package:examy_app/features/exam/exam_questions/domain/entities/exam_result_entity.dart';
import 'package:examy_app/features/exam/exam_questions/domain/entities/question_entity.dart';

abstract interface class ExamQuestionsRepo {
  Future<BaseResponse<List<QuestionEntity>>> getExamQuestions(String examId);
  Future<BaseResponse<ExamResultEntity>> checkAnswers(
    CheckAnswersRequestEntity request,
  );
}
