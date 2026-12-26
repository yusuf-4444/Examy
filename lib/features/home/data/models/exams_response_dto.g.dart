// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'exams_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ExamsMetadataDto _$ExamsMetadataDtoFromJson(Map<String, dynamic> json) =>
    ExamsMetadataDto(
      currentPage: (json['currentPage'] as num?)?.toInt(),
      numberOfPages: (json['numberOfPages'] as num?)?.toInt(),
      limit: (json['limit'] as num?)?.toInt(),
    );

Map<String, dynamic> _$ExamsMetadataDtoToJson(ExamsMetadataDto instance) =>
    <String, dynamic>{
      'currentPage': instance.currentPage,
      'numberOfPages': instance.numberOfPages,
      'limit': instance.limit,
    };

ExamsResponseDto _$ExamsResponseDtoFromJson(Map<String, dynamic> json) =>
    ExamsResponseDto(
      message: json['message'] as String?,
      metadata: json['metadata'] == null
          ? null
          : ExamsMetadataDto.fromJson(json['metadata'] as Map<String, dynamic>),
      exams: (json['exams'] as List<dynamic>?)
          ?.map((e) => ExamDto.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$ExamsResponseDtoToJson(ExamsResponseDto instance) =>
    <String, dynamic>{
      'message': instance.message,
      'metadata': instance.metadata?.toJson(),
      'exams': instance.exams?.map((e) => e.toJson()).toList(),
    };
