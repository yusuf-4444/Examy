import 'package:examy_app/features/home/api/api_client/subjects_api_client.dart';
import 'package:examy_app/features/home/data/data_source/subjects_remote_data_source.dart';
import 'package:examy_app/features/home/data/models/subjects_response_dto.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: SubjectsRemoteDataSource)
class SubjectsRemoteDataSourceImpl implements SubjectsRemoteDataSource {
  final SubjectsApiClient _subjectsApiClient;

  SubjectsRemoteDataSourceImpl(this._subjectsApiClient);

  @override
  Future<SubjectsResponseDto> getSubjects() {
    return _subjectsApiClient.getSubjects();
  }
}
