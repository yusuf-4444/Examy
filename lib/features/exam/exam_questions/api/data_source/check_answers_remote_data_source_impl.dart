import 'package:examy_app/config/base_response/base_response.dart';
import 'package:examy_app/config/network/safe_api_call.dart';
import 'package:examy_app/features/exam/exam_questions/api/api_client/exam_questions_api_client.dart';
import 'package:examy_app/features/exam/exam_questions/data/data_source/check_answers_remote_data_source.dart';
import 'package:examy_app/features/exam/exam_questions/data/models/check_answers_request_dto.dart';
import 'package:examy_app/features/exam/exam_questions/data/models/check_answers_response_dto.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: CheckAnswersRemoteDataSource)
class CheckAnswersRemoteDataSourceImpl implements CheckAnswersRemoteDataSource {
  final ExamQuestionsApiClient examQuestionsApiClient;

  CheckAnswersRemoteDataSourceImpl({required this.examQuestionsApiClient});

  @override
  Future<BaseResponse<CheckAnswersResponseDto>> checkAnswers(
    CheckAnswersRequestDto request,
  ) async {
    return safeCallApi(() async {
      return await examQuestionsApiClient.checkAnswers(request);
    });
  }
}
