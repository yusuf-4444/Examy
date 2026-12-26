import 'package:examy_app/config/base_response/base_response.dart';
import 'package:examy_app/features/exam/exam_questions/data/models/check_answers_request_dto.dart';
import 'package:examy_app/features/exam/exam_questions/data/models/check_answers_response_dto.dart';

abstract interface class CheckAnswersRemoteDataSource {
  Future<BaseResponse<CheckAnswersResponseDto>> checkAnswers(
    CheckAnswersRequestDto request,
  );
}
