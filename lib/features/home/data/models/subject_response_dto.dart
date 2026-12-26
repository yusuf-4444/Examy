import 'package:examy_app/features/home/domain/entities/subject_entity.dart';
import 'package:json_annotation/json_annotation.dart';

part 'subject_response_dto.g.dart';

@JsonSerializable()
class SubjectDto {
  const SubjectDto({
    required this.id,
    required this.name,
    required this.icon,
    this.createdAt,
  });

  @JsonKey(name: '_id', defaultValue: '')
  final String id;
  @JsonKey(defaultValue: '')
  final String name;
  @JsonKey(defaultValue: '')
  final String icon;
  final String? createdAt;

  factory SubjectDto.fromJson(Map<String, dynamic> json) =>
      _$SubjectDtoFromJson(json);

  Map<String, dynamic> toJson() => _$SubjectDtoToJson(this);

  SubjectEntity toDomain() => SubjectEntity(
    id: id,
    name: name,
    icon: icon,
    createdAt: DateTime.tryParse(createdAt ?? ''),
  );
}
