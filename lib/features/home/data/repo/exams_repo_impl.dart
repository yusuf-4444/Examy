import 'package:examy_app/config/base_response/base_response.dart';
import 'package:examy_app/config/network/safe_api_call.dart';
import 'package:examy_app/features/home/data/data_source/exams_remote_data_source.dart';
import 'package:examy_app/features/home/domain/entities/exam_entity.dart';
import 'package:examy_app/features/home/domain/repo/exams_repo.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: ExamsRepo)
class ExamsRepoImpl implements ExamsRepo {
  final ExamsRemoteDataSource _examsRemoteDataSource;

  ExamsRepoImpl(this._examsRemoteDataSource);

  @override
  Future<BaseResponse<List<ExamEntity>>> getExams({String? subjectId}) {
    return safeCallApi(() async {
      final response = await _examsRemoteDataSource.getExams(
        subjectId: subjectId,
      );
      return response.toDomain();
    });
  }
}
