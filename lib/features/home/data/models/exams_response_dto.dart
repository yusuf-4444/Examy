import 'package:examy_app/features/home/data/models/exam_response_dto.dart';
import 'package:examy_app/features/home/domain/entities/exam_entity.dart';
import 'package:json_annotation/json_annotation.dart';

part 'exams_response_dto.g.dart';

@JsonSerializable()
class ExamsMetadataDto {
  const ExamsMetadataDto({this.currentPage, this.numberOfPages, this.limit});

  final int? currentPage;
  final int? numberOfPages;
  final int? limit;

  factory ExamsMetadataDto.fromJson(Map<String, dynamic> json) =>
      _$ExamsMetadataDtoFromJson(json);

  Map<String, dynamic> toJson() => _$ExamsMetadataDtoToJson(this);
}

@JsonSerializable(explicitToJson: true)
class ExamsResponseDto {
  const ExamsResponseDto({this.message, this.metadata, this.exams});

  final String? message;
  final ExamsMetadataDto? metadata;
  final List<ExamDto>? exams;

  factory ExamsResponseDto.fromJson(Map<String, dynamic> json) =>
      _$ExamsResponseDtoFromJson(json);

  Map<String, dynamic> toJson() => _$ExamsResponseDtoToJson(this);

  List<ExamEntity> toDomain() =>
      (exams ?? []).map((e) => e.toDomain()).toList();
}
