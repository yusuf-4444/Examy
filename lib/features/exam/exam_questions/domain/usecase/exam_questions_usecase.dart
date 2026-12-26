import 'package:examy_app/config/base_response/base_response.dart';
import 'package:examy_app/features/exam/exam_questions/domain/entities/question_entity.dart';
import 'package:examy_app/features/exam/exam_questions/domain/repo/exam_questions_repo.dart';
import 'package:injectable/injectable.dart';

@Injectable()
class ExamQuestionsUsecase {
  final ExamQuestionsRepo _repo;

  ExamQuestionsUsecase(this._repo);

  Future<BaseResponse<List<QuestionEntity>>> getExamQuestions(String examId) {
    return _repo.getExamQuestions(examId);
  }
}
