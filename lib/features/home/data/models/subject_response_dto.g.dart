// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'subject_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SubjectDto _$SubjectDtoFromJson(Map<String, dynamic> json) => SubjectDto(
  id: json['_id'] as String? ?? '',
  name: json['name'] as String? ?? '',
  icon: json['icon'] as String? ?? '',
  createdAt: json['createdAt'] as String?,
);

Map<String, dynamic> _$SubjectDtoToJson(SubjectDto instance) =>
    <String, dynamic>{
      '_id': instance.id,
      'name': instance.name,
      'icon': instance.icon,
      'createdAt': instance.createdAt,
    };
