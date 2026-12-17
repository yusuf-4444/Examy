import 'package:examy_app/config/base_response/base_response.dart';
import 'package:examy_app/features/home/domain/entities/exam_entity.dart';
import 'package:examy_app/features/home/domain/repo/exams_repo.dart';
import 'package:injectable/injectable.dart';

@injectable
class GetExamsUsecase {
  final ExamsRepo _examsRepo;

  GetExamsUsecase(this._examsRepo);

  Future<BaseResponse<List<ExamEntity>>> call(String? subjectId) async {
    return await _examsRepo.getExams(subjectId: subjectId);
  }
}
