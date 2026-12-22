// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'exam_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ExamDto _$ExamDtoFromJson(Map<String, dynamic> json) => ExamDto(
  id: json['_id'] as String? ?? '',
  title: json['title'] as String? ?? '',
  duration: (json['duration'] as num?)?.toInt() ?? 0,
  subject: json['subject'] as String? ?? '',
  numberOfQuestions: (json['numberOfQuestions'] as num?)?.toInt() ?? 0,
  active: json['active'] as bool? ?? false,
  createdAt: json['createdAt'] as String?,
);

Map<String, dynamic> _$ExamDtoToJson(ExamDto instance) => <String, dynamic>{
  '_id': instance.id,
  'title': instance.title,
  'duration': instance.duration,
  'subject': instance.subject,
  'numberOfQuestions': instance.numberOfQuestions,
  'active': instance.active,
  'createdAt': instance.createdAt,
};
