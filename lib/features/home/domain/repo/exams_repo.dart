import 'package:examy_app/config/base_response/base_response.dart';
import 'package:examy_app/features/home/domain/entities/exam_entity.dart';

abstract interface class ExamsRepo {
  Future<BaseResponse<List<ExamEntity>>> getExams({String? subjectId});
}
