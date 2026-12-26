import 'package:examy_app/features/exam/exam_questions/api/api_client/exam_questions_api_client.dart';
import 'package:examy_app/features/exam/exam_questions/data/data_source/exam_questions_remote_data_source.dart';
import 'package:examy_app/features/exam/exam_questions/data/models/questions_response_dto.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: ExamQuestionsRemoteDataSource)
class ExamQuestionsRemoteDataSourceImpl
    implements ExamQuestionsRemoteDataSource {
  final ExamQuestionsApiClient _apiClient;

  ExamQuestionsRemoteDataSourceImpl(this._apiClient);

  @override
  Future<QuestionsResponseDto> getExamQuestions(String examId) async {
    return _apiClient.getExamQuestions(examId);
  }
}
