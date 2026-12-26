// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'correct_questions_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CorrectQuestionsDto _$CorrectQuestionsDtoFromJson(Map<String, dynamic> json) =>
    CorrectQuestionsDto(
      id: json['QID'] as String,
      question: json['Question'] as String,
      correctAnswer: json['correctAnswer'] as String,
    );

Map<String, dynamic> _$CorrectQuestionsDtoToJson(
  CorrectQuestionsDto instance,
) => <String, dynamic>{
  'QID': instance.id,
  'Question': instance.question,
  'correctAnswer': instance.correctAnswer,
};
