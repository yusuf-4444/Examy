import 'package:examy_app/features/home/data/models/subjects_response_dto.dart';

abstract interface class SubjectsRemoteDataSource {
  Future<SubjectsResponseDto> getSubjects();
}
