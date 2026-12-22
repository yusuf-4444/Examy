import 'package:examy_app/config/base_response/base_response.dart';
import 'package:examy_app/config/network/safe_api_call.dart';
import 'package:examy_app/features/home/data/data_source/subjects_remote_data_source.dart';
import 'package:examy_app/features/home/domain/entities/subject_entity.dart';
import 'package:examy_app/features/home/domain/repo/subjects_repo.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: SubjectsRepo)
class SubjectsRepoImpl implements SubjectsRepo {
  final SubjectsRemoteDataSource _subjectsRemoteDataSource;

  SubjectsRepoImpl(this._subjectsRemoteDataSource);

  @override
  Future<BaseResponse<List<SubjectEntity>>> getSubjects() {
    return safeCallApi(() async {
      final response = await _subjectsRemoteDataSource.getSubjects();
      return response.toDomain();
    });
  }
}
