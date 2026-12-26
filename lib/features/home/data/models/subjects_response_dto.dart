import 'package:examy_app/features/home/data/models/subject_response_dto.dart';
import 'package:examy_app/features/home/domain/entities/subject_entity.dart';
import 'package:json_annotation/json_annotation.dart';

part 'subjects_response_dto.g.dart';

@JsonSerializable()
class SubjectsMetadataDto {
  const SubjectsMetadataDto({this.currentPage, this.numberOfPages, this.limit});

  final int? currentPage;
  final int? numberOfPages;
  final int? limit;

  factory SubjectsMetadataDto.fromJson(Map<String, dynamic> json) =>
      _$SubjectsMetadataDtoFromJson(json);

  Map<String, dynamic> toJson() => _$SubjectsMetadataDtoToJson(this);
}

@JsonSerializable(explicitToJson: true)
class SubjectsResponseDto {
  const SubjectsResponseDto({this.message, this.metadata, this.subjects});

  final String? message;
  final SubjectsMetadataDto? metadata;
  final List<SubjectDto>? subjects;

  factory SubjectsResponseDto.fromJson(Map<String, dynamic> json) =>
      _$SubjectsResponseDtoFromJson(json);

  Map<String, dynamic> toJson() => _$SubjectsResponseDtoToJson(this);

  List<SubjectEntity> toDomain() =>
      (subjects ?? []).map((s) => s.toDomain()).toList();
}
