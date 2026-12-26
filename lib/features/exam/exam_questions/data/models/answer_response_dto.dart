import 'package:examy_app/features/exam/exam_questions/domain/entities/answer_entity.dart';
import 'package:json_annotation/json_annotation.dart';

part 'answer_response_dto.g.dart';

@JsonSerializable()
class AnswerDto {
  AnswerDto({this.answer, this.key});

  final String? answer;
  final String? key;

  factory AnswerDto.fromJson(Map<String, dynamic> json) =>
      _$AnswerDtoFromJson(json);

  AnswerEntity toDomain() => AnswerEntity(key: key ?? '', text: answer ?? '');
}
