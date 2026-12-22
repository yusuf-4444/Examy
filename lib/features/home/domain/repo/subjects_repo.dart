import 'package:examy_app/config/base_response/base_response.dart';
import 'package:examy_app/features/home/domain/entities/subject_entity.dart';

abstract interface class SubjectsRepo {
  Future<BaseResponse<List<SubjectEntity>>> getSubjects();
}
