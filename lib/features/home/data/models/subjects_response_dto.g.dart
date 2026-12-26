// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'subjects_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SubjectsMetadataDto _$SubjectsMetadataDtoFromJson(Map<String, dynamic> json) =>
    SubjectsMetadataDto(
      currentPage: (json['currentPage'] as num?)?.toInt(),
      numberOfPages: (json['numberOfPages'] as num?)?.toInt(),
      limit: (json['limit'] as num?)?.toInt(),
    );

Map<String, dynamic> _$SubjectsMetadataDtoToJson(
  SubjectsMetadataDto instance,
) => <String, dynamic>{
  'currentPage': instance.currentPage,
  'numberOfPages': instance.numberOfPages,
  'limit': instance.limit,
};

SubjectsResponseDto _$SubjectsResponseDtoFromJson(Map<String, dynamic> json) =>
    SubjectsResponseDto(
      message: json['message'] as String?,
      metadata: json['metadata'] == null
          ? null
          : SubjectsMetadataDto.fromJson(
              json['metadata'] as Map<String, dynamic>,
            ),
      subjects: (json['subjects'] as List<dynamic>?)
          ?.map((e) => SubjectDto.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$SubjectsResponseDtoToJson(
  SubjectsResponseDto instance,
) => <String, dynamic>{
  'message': instance.message,
  'metadata': instance.metadata?.toJson(),
  'subjects': instance.subjects?.map((e) => e.toJson()).toList(),
};
