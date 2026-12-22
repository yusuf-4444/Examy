import 'package:dio/dio.dart';
import 'package:examy_app/core/constants/app_endpoints.dart';
import 'package:examy_app/features/home/data/models/subjects_response_dto.dart';
import 'package:injectable/injectable.dart';
import 'package:retrofit/retrofit.dart';

part 'subjects_api_client.g.dart';

@lazySingleton
@RestApi()
abstract class SubjectsApiClient {
  @factoryMethod
  factory SubjectsApiClient(Dio dio) = _SubjectsApiClient;

  @GET(AppEndpoints.subjectsEndpoint)
  Future<SubjectsResponseDto> getSubjects();
}
