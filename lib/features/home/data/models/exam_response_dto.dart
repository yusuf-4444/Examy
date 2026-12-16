import 'package:examy_app/features/home/domain/entities/exam_entity.dart';
import 'package:json_annotation/json_annotation.dart';

part 'exam_response_dto.g.dart';

@JsonSerializable()
class ExamDto {
  const ExamDto({
    required this.id,
    required this.title,
    required this.duration,
    required this.subject,
    required this.numberOfQuestions,
    required this.active,
    this.createdAt,
  });

  @JsonKey(name: '_id', defaultValue: '')
  final String id;
  @JsonKey(defaultValue: '')
  final String title;
  @JsonKey(defaultValue: 0)
  final int duration;
  @JsonKey(defaultValue: '')
  final String subject;
  @JsonKey(defaultValue: 0)
  final int numberOfQuestions;
  @JsonKey(defaultValue: false)
  final bool active;
  final String? createdAt;

  factory ExamDto.fromJson(Map<String, dynamic> json) =>
      _$ExamDtoFromJson(json);

  Map<String, dynamic> toJson() => _$ExamDtoToJson(this);

  ExamEntity toDomain() => ExamEntity(
    id: id,
    title: title,
    duration: duration,
    subjectId: subject,
    numberOfQuestions: numberOfQuestions,
    active: active,
    createdAt: DateTime.tryParse(createdAt ?? ''),
  );
}
