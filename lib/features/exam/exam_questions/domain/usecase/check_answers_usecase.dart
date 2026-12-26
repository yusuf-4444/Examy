import 'package:examy_app/config/base_response/base_response.dart';
import 'package:examy_app/features/exam/exam_questions/domain/entities/check_answers_request_entity.dart';
import 'package:examy_app/features/exam/exam_questions/domain/entities/exam_result_entity.dart';
import 'package:examy_app/features/exam/exam_questions/domain/repo/exam_questions_repo.dart'
    show ExamQuestionsRepo;
import 'package:injectable/injectable.dart';

@injectable
class CheckAnswersUsecase {
  final ExamQuestionsRepo _repo;

  CheckAnswersUsecase(this._repo);

  Future<BaseResponse<ExamResultEntity>> checkAnswers(
    CheckAnswersRequestEntity request,
  ) async {
    return _repo.checkAnswers(request);
  }
}
