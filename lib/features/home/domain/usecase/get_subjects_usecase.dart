import 'package:examy_app/config/base_response/base_response.dart';
import 'package:examy_app/features/home/domain/entities/subject_entity.dart';
import 'package:examy_app/features/home/domain/repo/subjects_repo.dart';
import 'package:injectable/injectable.dart';

@injectable
class GetSubjectsUsecase {
  final SubjectsRepo _subjectsRepo;

  GetSubjectsUsecase({required this._subjectsRepo});

  Future<BaseResponse<List<SubjectEntity>>> call() async {
    return await _subjectsRepo.getSubjects();
  }
}
