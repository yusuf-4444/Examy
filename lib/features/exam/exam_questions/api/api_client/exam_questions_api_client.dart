import 'package:dio/dio.dart';
import 'package:examy_app/core/constants/app_endpoints.dart';
import 'package:examy_app/features/exam/exam_questions/data/models/check_answers_request_dto.dart';
import 'package:examy_app/features/exam/exam_questions/data/models/check_answers_response_dto.dart';
import 'package:examy_app/features/exam/exam_questions/data/models/questions_response_dto.dart';
import 'package:injectable/injectable.dart';
import 'package:retrofit/retrofit.dart';

part 'exam_questions_api_client.g.dart';

@lazySingleton
@RestApi()
abstract class ExamQuestionsApiClient {
  @factoryMethod
  factory ExamQuestionsApiClient(Dio dio) = _ExamQuestionsApiClient;

  @GET(AppEndpoints.examQuestionsEndpoint)
  Future<QuestionsResponseDto> getExamQuestions(@Query('exam') String examId);

  @POST(AppEndpoints.checkAnswersEndpoint)
  Future<CheckAnswersResponseDto> checkAnswers(
    @Body() CheckAnswersRequestDto body,
  );
}
