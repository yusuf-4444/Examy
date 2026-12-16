import 'package:examy_app/features/home/api/api_client/exams_api_client.dart';
import 'package:examy_app/features/home/data/data_source/exams_remote_data_source.dart';
import 'package:examy_app/features/home/data/models/exams_response_dto.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: ExamsRemoteDataSource)
class ExamsRemoteDataSourceImpl implements ExamsRemoteDataSource {
  final ExamsApiClient _examsApiClient;

  ExamsRemoteDataSourceImpl(this._examsApiClient);

  @override
  Future<ExamsResponseDto> getExams({String? subjectId}) {
    return _examsApiClient.getExams(subjectId: subjectId);
  }
}
