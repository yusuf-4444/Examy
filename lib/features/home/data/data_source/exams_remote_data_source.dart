import 'package:examy_app/features/home/data/models/exams_response_dto.dart';

abstract interface class ExamsRemoteDataSource {
  Future<ExamsResponseDto> getExams({String? subjectId});
}
