import 'package:dio/dio.dart';
import 'package:examy_app/core/constants/app_endpoints.dart';
import 'package:examy_app/features/home/data/models/exams_response_dto.dart';
import 'package:injectable/injectable.dart';
import 'package:retrofit/retrofit.dart';

part 'exams_api_client.g.dart';

@lazySingleton
@RestApi()
abstract class ExamsApiClient {
  @factoryMethod
  factory ExamsApiClient(Dio dio) = _ExamsApiClient;

  @GET(AppEndpoints.examsEndpoint)
  Future<ExamsResponseDto> getExams({@Query('subject') String? subjectId});
}
